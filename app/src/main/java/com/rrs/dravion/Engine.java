package com.rrs.dravion;

import android.app.usage.UsageEvents;
import android.app.usage.UsageStats;
import android.app.usage.UsageStatsManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.os.BatteryManager;
import android.view.inputmethod.InputMethodInfo;
import android.view.inputmethod.InputMethodManager;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;

/**
 * Foreground detection -> desired Hz -> one serialized apply lane.
 *
 * Bug2/3: EVERY apply (Accessibility, Usage poll, UI threads, Tile,
 * Touch Adaptive) goes through the single "mirahz-apply" lane; no
 * background thread writes directly any more. Pending applies are
 * latest-only coalesced, so a slow wireless connect cannot queue up
 * stale Hz writes behind it. Service OFF bumps the generation and
 * clears the pending slot, so a queued forced write can never land
 * after OFF; OFF itself uses the fast-writer order for instant Auto.
 */
public final class Engine {
    private Engine() {}

    public static volatile String foregroundPkg = "";
    /** When foregroundPkg last changed (0.12.3 usage-rescue guard). */
    public static volatile long foregroundSinceMs = System.currentTimeMillis();

    public static void setForegroundPkg(String pkg) {
        if (pkg != null && !pkg.equals(foregroundPkg)) {
            foregroundPkg = pkg;
            foregroundSinceMs = System.currentTimeMillis();
            // Round 7 Bug 1: every foreground change starts a new
            // session, even when pre-set outside onForeground
            // (Accessibility service-OFF/not-driving, Tile), or
            // Smart Session/Touch idle see a stale/0 start.
            sessionStartMs = foregroundSinceMs;
            smartSuggestedFor = "";
        }
    }
    public static volatile int currentHz = 0;
    /**
     * 0.12.7 watchdog rescue memory: last app a forced rate was
     * successfully applied for. If a popup steals Auto while this
     * app is still present (fullscreen behind the popup, or
     * paused-not-stopped), the monitor restores its rate.
     */
    public static volatile String lastForcedPkg = "";
    public static volatile int lastForcedHz = 0;
    public static volatile long lastForcedAtMs = 0L;
    private static volatile String lastAppliedPkg = "";
    private static volatile int lastAppliedHz = -999;
    public static volatile long sessionStartMs = 0;
    public static volatile String smartSuggestedFor = "";

    /** Result of an apply: ok + the Hz that was actually requested. */
    public interface ApplyCallback {
        void onResult(boolean ok, int hz);
    }

    private static final ExecutorService APPLY_EXEC =
            Executors.newSingleThreadExecutor(r -> {
                Thread t = new Thread(r, "mirahz-apply"); t.setDaemon(true); return t;
            });

    /** Bumped on Service OFF; queued applies from before are dropped. */
    private static final AtomicLong GENERATION = new AtomicLong(0);

    private static final class Pending {
        final Context ctx;
        final String pkg;
        final int hz;
        final boolean force;
        final long gen;
        final List<ApplyCallback> callbacks = new ArrayList<>();

        Pending(Context ctx, String pkg, int hz, boolean force, long gen,
                ApplyCallback cb) {
            this.ctx = ctx;
            this.pkg = pkg;
            this.hz = hz;
            this.force = force;
            this.gen = gen;
            if (cb != null) callbacks.add(cb);
        }
    }

    // 0.11.7: failure backoff so the 500ms usage poll does not rewrite
    // + log every tick. 2s doubling to 30s; success resets. Forced
    // applies (user tap / rule change / refresh) bypass the backoff.
    private static volatile long failBackoffUntilMs = 0L;
    private static volatile int failStreak = 0;

    static void noteApplyResult(boolean ok) {
        if (ok) { failStreak = 0; failBackoffUntilMs = 0L; return; }
        failStreak = Math.min(failStreak + 1, 5);
        long wait = Math.min(30_000L, 2_000L << (failStreak - 1));
        failBackoffUntilMs = System.currentTimeMillis() + wait;
    }

    private static final Object PENDING_LOCK = new Object();
    private static Pending pending; // guarded by PENDING_LOCK
    private static final AtomicBoolean DRAIN_SCHEDULED = new AtomicBoolean(false);

    private static boolean onLane() {
        return "mirahz-apply".equals(Thread.currentThread().getName());
    }

    public static int desiredHz(Context c, String pkg) {
        // schedule / power / battery rules first
        SharedPreferences r = Prefs.rules(c);
        if (Prefs.boolSafe(r, "power_on", false)) {
            BatteryManager bm = (BatteryManager) c.getSystemService(Context.BATTERY_SERVICE);
            int lvl = bm.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY);
            if (lvl >= 0 && lvl <= Prefs.intSafe(r, "power_thresh", 20)) return Prefs.nearestValidHz(Prefs.intSafe(r, "power_hz", 60)) == 0 ? 60 : Prefs.nearestValidHz(Prefs.intSafe(r, "power_hz", 60));
        }
        if (Prefs.boolSafe(c, "batteryEnabled", false)) {
            BatteryManager bm = (BatteryManager) c.getSystemService(Context.BATTERY_SERVICE);
            int lvl = bm.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY);
            String raw = Prefs.stringSafe(c, "batteryLevel", "15");
            int th = 15;
            try { th = Integer.parseInt(raw != null ? raw : "15"); } catch (Exception ignored) {}
            if (lvl >= 0 && lvl <= th) return 60;
        }
        if (Prefs.boolSafe(r, "sched_on", false)) {
            Calendar cal = Calendar.getInstance();
            int now = cal.get(Calendar.HOUR_OF_DAY) * 60 + cal.get(Calendar.MINUTE);
            int s = Prefs.intSafe(r, "sched_start", 1320);
            int e = Prefs.intSafe(r, "sched_end", 420);
            boolean inside = s <= e ? (now >= s && now < e) : (now >= s || now < e);
            if (inside) { int v = Prefs.nearestValidHz(Prefs.intSafe(r, "sched_hz", 60)); return v == 0 ? 60 : v; }
        }
        int app = Prefs.rateForApp(c, pkg);
        if (app > 0) return app;
        // Bug4: categoryName returns "Others" for undefined-category
        // apps, so the Others rate applies here too.
        String catName = Prefs.categoryName(c, pkg);
        if (catName != null) {
            int ch = Prefs.rateForCategory(c, catName);
            if (ch > 0) return ch;
        }
        return 0;
    }

    // ---- 0.11.8 popup/transient foreground guard ----
    // Log proof (2026-12-28): a Game Space popup (com.oplus.games),
    // an "android" system dialog and similar overlays were treated
    // as real foreground apps, so their desired Hz = Auto deleted
    // the peak/min/user keys and killed Free Fire's forced 120Hz
    // while/after the popup. Only com.android.systemui was ignored
    // before. A transient package never becomes foregroundPkg and
    // never applies; the previous app's rate simply holds. An
    // explicit per-app rate set by the user always wins.
    private static final Set<String> TRANSIENT_PKGS = new HashSet<>(Arrays.asList(
            "android",
            "com.android.systemui",
            "com.oplus.games",
            "com.coloros.gamespace",
            "com.coloros.assistantscreen",
            "com.oplus.screenshot",
            "com.coloros.screenshot",
            "com.android.intentresolver",
            "com.android.packageinstaller",
            "com.google.android.packageinstaller",
            "com.android.permissioncontroller",
            "com.google.android.permissioncontroller",
            // 0.12.0 all-phones popup helpers (explicit per-app rate
            // still wins; generic system-no-launcher rule below
            // covers the rest on every OEM).
            "com.samsung.android.game.gametools",
            "com.samsung.android.app.smartcapture",
            "com.samsung.android.app.cocktailbarservice",
            "com.samsung.android.bixby.agent",
            "com.miui.screenshot",
            "com.miui.gamebooster",
            "com.xiaomi.gameturbo",
            "com.vivo.game",
            "com.vivo.smartshot",
            "com.iqoo.game",
            "com.huawei.gameassistant",
            "com.hihonor.gameassistant",
            "com.motorola.gamemode",
            "com.sonymobile.gameenhancer",
            "com.asus.gamecenter.service",
            "com.google.android.apps.googleassistant"));
    /** Package-intrinsic classification cache; the rate check stays live. */
    private static final ConcurrentHashMap<String, Boolean> TRANSIENT_CACHE =
            new ConcurrentHashMap<>();
    private static volatile Set<String> imePkgs = null;
    private static volatile long imePkgsAtMs = 0L;

    public static boolean isTransientForeground(Context c, String pkg) {
        if (pkg == null || pkg.isEmpty()) return false;
        // MiraHz itself and Settings are real foreground, always.
        // (The launcher has a launch intent, so the generic rule
        // below already keeps it real.)
        if ("com.rrs.dravion".equals(pkg)
                || "com.android.settings".equals(pkg)) return false;
        // Explicit user choice wins, checked live, never cached.
        // 0.11.9: fail open on ANY error here; this runs inside
        // Accessibility bind/event callbacks, where a throw can
        // get the whole service marked "Not working" by ColorOS.
        try {
            if (Prefs.rateForApp(c, pkg) > 0) return false;
        } catch (Throwable t) { return false; }
        Boolean cached = TRANSIENT_CACHE.get(pkg);
        if (cached != null) return cached;
        boolean transientPkg = classifyTransient(c, pkg);
        if (TRANSIENT_CACHE.size() > 512) TRANSIENT_CACHE.clear();
        TRANSIENT_CACHE.put(pkg, transientPkg);
        return transientPkg;
    }

    private static boolean classifyTransient(Context c, String pkg) {
        try {
            if (TRANSIENT_PKGS.contains(pkg)) return true;
            // 0.12.0: OEM helper naming patterns (game overlay /
            // screenshot / edge panel) on brands we have not listed,
            // system apps only so a user game with a similar name
            // is never held.
            String low = pkg.toLowerCase(java.util.Locale.US);
            if (low.contains("screenshot") || low.contains("smartcapture")
                    || low.contains("gametool") || low.contains("gamebooster")
                    || low.contains("gamespace") || low.contains("gameassistant")
                    || low.contains("gamemode") || low.contains("gameenhancer")
                    || low.contains("cocktailbar") || low.contains("edgepanel")) {
                ApplicationInfo ai0 = c.getPackageManager()
                        .getApplicationInfo(pkg, 0);
                if ((ai0.flags & ApplicationInfo.FLAG_SYSTEM) != 0) return true;
            }
            if (pkg.contains("inputmethod") || pkg.endsWith(".ime")
                    || pkg.contains(".ime.")) return true;
            if (imePackages(c).contains(pkg)) return true;
            // Generic rule: a system app with no launcher entry is
            // a popup/overlay/helper, not an app the user opened.
            ApplicationInfo ai = c.getPackageManager().getApplicationInfo(pkg, 0);
            boolean system = (ai.flags & ApplicationInfo.FLAG_SYSTEM) != 0;
            return system && c.getPackageManager()
                    .getLaunchIntentForPackage(pkg) == null;
        } catch (Throwable t) {
            return false; // fail open: treat as a real app
        }
    }

    private static Set<String> imePackages(Context c) {
        long now = System.currentTimeMillis();
        Set<String> cur = imePkgs;
        if (cur != null && now - imePkgsAtMs < 300_000L) return cur;
        Set<String> found = new HashSet<>();
        try {
            InputMethodManager imm = (InputMethodManager)
                    c.getSystemService(Context.INPUT_METHOD_SERVICE);
            if (imm != null) {
                for (InputMethodInfo info : imm.getInputMethodList()) {
                    if (info.getPackageName() != null) {
                        found.add(info.getPackageName());
                    }
                }
            }
        } catch (Exception ignored) {}
        imePkgs = found;
        imePkgsAtMs = now;
        return found;
    }

    /** Throttled hold log shared by the Engine + Accessibility paths. */
    public static void noteTransientHold(Context c, String pkg) {
        String prev = foregroundPkg;
        if (prev.isEmpty() || prev.equals(pkg)) return;
        // 0.12.3: 10-minute throttle (the 2026-12-30 log had 1562
        // hold lines); key includes what is held so a real change
        // of held app/rate still logs once.
        EventLog.logThrottled(c, "I", "Engine",
                "Popup/transient " + pkg + " ignored, holding " + prev
                        + " " + (currentHz <= 0 ? "Auto" : currentHz + "Hz"),
                "transient-hold:" + pkg + ":" + prev + ":" + currentHz,
                600_000L);
    }

    /**
     * 0.12.14 permanent popup gate (user order: "popup count hi
     * nahi honi chahiye"): while a forced-rate app is tracked
     * foreground and window evidence shows it still present
     * behind {@code pkg} -- fullscreen behind a smaller window,
     * both reported fullscreen, or pkg overlapping it -- pkg is
     * a popup and is NEVER counted as foreground: no rate write,
     * no foreground/header change, on any dispatch path
     * (Accessibility, Usage, reconcile). Phone proof 2027-01-01:
     * YouTube Music popup applied Auto, watchdog rescued 120Hz a
     * second later; that flip drops the game to 60fps. Explicit
     * per-app/category rates and proven fullscreen/split (the
     * engines' own decisions, candidate fullscreen with prev
     * gone/shrunk) still dispatch. No window evidence (service
     * unbound) = no gate here; the engines' lifecycle decisions
     * and the watchdog remain the backstop.
     */
    public static boolean popupGateHolds(Context c, String pkg) {
        try {
            if (pkg == null || pkg.isEmpty() || !Prefs.serviceOn(c)) {
                return false;
            }
            String prev = foregroundPkg;
            if (prev.isEmpty() || prev.equals(pkg)) return false;
            if (desiredHz(c, prev) <= 0) return false;
            if (explicitRateForApp(c, pkg) > 0) return false;
            int[] pct = com.rrs.dravion.services
                    .DravionAccessibilityService
                    .windowPercentsOf(pkg, prev);
            int candPct = pct[0], prevPct = pct[1], overlap = pct[2];
            boolean holds =
                    // Forced app fullscreen behind a smaller or
                    // unreadable candidate window.
                    (prevPct >= PopupHold.FULLSCREEN_PCT
                            && candPct < PopupHold.FULLSCREEN_PCT)
                    // Both reported fullscreen: full-bounds popup
                    // or switch animation; recheck/poll resolves.
                    || (prevPct >= PopupHold.FULLSCREEN_PCT
                            && candPct >= PopupHold.FULLSCREEN_PCT)
                    // Candidate floats over the forced app.
                    || (candPct >= 0
                            && candPct < PopupHold.FULLSCREEN_PCT
                            && prevPct >= 50
                            && overlap >= PopupHold.POPUP_OVERLAP_PCT)
                    // Full-bounds popup covering a mostly-
                    // fullscreen forced app (Chowkidar R1).
                    || (candPct >= PopupHold.FULLSCREEN_PCT
                            && prevPct >= PopupHold.FULL_BOUNDS_PREV_PCT
                            && overlap
                                    >= PopupHold.FULL_BOUNDS_OVERLAP_PCT);
            if (holds) notePopupHold(c, pkg, prev, "popup-gate");
            return holds;
        } catch (Throwable t) {
            return false;
        }
    }

    public static void onForeground(Context c, String pkg) {
        onForeground(c, pkg, null);
    }

    public static void onForeground(Context c, String pkg, ApplyCallback cb) {
        if (pkg.isEmpty()) {
            if (cb != null) cb.onResult(false, 0);
            return;
        }
        // 0.11.8: popup/transient packages must not steal the
        // foreground or apply Auto over a game. Hold the previous
        // app's rate and report success-holding so callers do not
        // retry-spam; when the real app returns it differs from
        // the popup package, so it redispatches normally. This
        // guard covers Accessibility, the Usage poll and every
        // other onForeground caller.
        if (isTransientForeground(c, pkg)) {
            noteTransientHold(c, pkg);
            if (cb != null) cb.onResult(true, currentHz);
            return;
        }
        // 0.12.14: popup over a forced app is not counted as
        // foreground at all (see popupGateHolds). Report
        // success-holding so callers do not retry-spam; the
        // forced app stays tracked and its rate untouched.
        if (popupGateHolds(c, pkg)) {
            if (cb != null) cb.onResult(true, currentHz);
            return;
        }
        boolean changed = !pkg.equals(foregroundPkg);
        setForegroundPkg(pkg);
        // A real announcement of the same app (returning to it)
        // also moves the rescue guard: an app used before this
        // moment must not be rescued over it (Chowkidar S2).
        foregroundSinceMs = System.currentTimeMillis();
        if (changed) {
            sessionStartMs = System.currentTimeMillis();
            smartSuggestedFor = "";
        }
        if (!Prefs.serviceOn(c)) {
            if (cb != null) cb.onResult(false, 0);
            return;
        }
        applyForAsync(c, pkg, false, cb);
    }

    /**
     * Queue an apply for pkg's desired Hz on the lane. Returns true
     * when queued (or already applied at that Hz); the real write
     * result arrives via applyForAsync's callback. Never writes on
     * the caller's thread (Bug3 bypass closed), except when already
     * running on the lane itself.
     */
    public static boolean applyFor(Context c, String pkg, boolean force) {
        return applyForAsync(c, pkg, force, null);
    }

    public static boolean applyForAsync(Context c, String pkg, boolean force,
                                        ApplyCallback cb) {
        if (!Prefs.serviceOn(c)) {
            if (cb != null) cb.onResult(false, 0);
            return false;
        }
        int hz = desiredHz(c, pkg);
        return enqueue(c, pkg, hz, force, cb);
    }

    /** Apply an explicit Hz (Touch Adaptive idle drop) on the same lane. */
    public static boolean applyHzAsync(Context c, int hz, ApplyCallback cb) {
        if (!Prefs.serviceOn(c)) {
            if (cb != null) cb.onResult(false, hz);
            return false;
        }
        return enqueue(c, foregroundPkg, hz, true, cb);
    }

    private static boolean enqueue(Context c, String pkg, int hz, boolean force,
                                   ApplyCallback cb) {
        // Same rate already applied (incl. Auto -> Auto on app switch):
        // no rewrite, no log. Only a SUCCESSFUL apply sets
        // lastAppliedHz, so a failed apply never dedupe-locks the
        // retry/fallback (Bug1/5).
        // 0.12.8: dedupe must ALSO prove the stored keys still hold
        // that rate. Phone log 2026-12-31: Free Fire capped 60Hz,
        // no MiraHz write in 10s, LogFox settled 90Hz -- the keys
        // no longer held 120 (another writer, e.g. SmartHertz
        // running alongside, or GameSpace/system reset them), but
        // lastAppliedHz==120 dedupe-locked every re-apply. A keys
        // mismatch falls through and rewrites immediately.
        if (!force && hz == lastAppliedHz
                && RateWriter.matchesDesired(c, hz)) {
            lastAppliedPkg = pkg;
            if (cb != null) cb.onResult(true, hz);
            return true;
        }
        if (!force && System.currentTimeMillis() < failBackoffUntilMs) {
            if (cb != null) cb.onResult(false, hz);
            return false;
        }
        Context app = c.getApplicationContext();
        if (onLane()) {
            boolean ok = applyNow(app, pkg, hz, force, GENERATION.get());
            if (cb != null) cb.onResult(ok, hz);
            return ok;
        }
        Pending next = new Pending(app, pkg, hz, force, GENERATION.get(), cb);
        synchronized (PENDING_LOCK) {
            if (pending != null) {
                // Latest-only coalescing (Bug2): the newest request
                // replaces the queued one; earlier callbacks still
                // fire with the result that actually lands.
                next.callbacks.addAll(0, pending.callbacks);
            }
            pending = next;
        }
        scheduleDrain();
        return true;
    }

    private static void scheduleDrain() {
        if (DRAIN_SCHEDULED.compareAndSet(false, true)) {
            APPLY_EXEC.execute(Engine::drain);
        }
    }

    private static void drain() {
        try {
            while (true) {
                Pending p;
                synchronized (PENDING_LOCK) {
                    p = pending;
                    pending = null;
                }
                if (p == null) return;
                boolean ok;
                try {
                    ok = applyNow(p.ctx, p.pkg, p.hz, p.force, p.gen);
                } catch (Exception e) {
                    // Callbacks must always fire, even on a writer
                    // exception, or callers wait forever.
                    ok = false;
                    EventLog.log(p.ctx, "E", "Engine",
                            "Apply failed " + e.getClass().getSimpleName()
                                    + " " + e.getMessage());
                }
                for (ApplyCallback cb : p.callbacks) {
                    try { cb.onResult(ok, p.hz); } catch (Exception ignored) {}
                }
            }
        } finally {
            DRAIN_SCHEDULED.set(false);
            // A request that arrived while we were finishing must not
            // be stranded without a drain task.
            synchronized (PENDING_LOCK) {
                if (pending != null) scheduleDrain();
            }
        }
    }

    private static boolean applyNow(Context c, String pkg, int hz, boolean force, long gen) {
        if (gen != GENERATION.get()) return false; // stale: Service OFF happened
        if (!Prefs.serviceOn(c)) return false; // queued apply must not beat Service OFF
        if (!force && hz == lastAppliedHz
                && RateWriter.matchesDesired(c, hz)) {
            lastAppliedPkg = pkg; return true;
        }
        int prevHz = lastAppliedHz;
        boolean ok = Writers.apply(c, hz);
        noteApplyResult(ok);
        if (ok) {
            if (hz != prevHz) {
                String used = Writers.lastWriter;
                EventLog.log(c, "I", "Engine", pkg + " -> " + (hz <= 0 ? "Auto" : hz + "Hz")
                        + " via " + (used != null ? used : "none"));
                EventLog.noteEngineChange(c, pkg, hz);
            }
            lastAppliedPkg = pkg;
            lastAppliedHz = hz;
            currentHz = hz;
            if (hz > 0 && pkg != null && !pkg.isEmpty()) {
                lastForcedPkg = pkg;
                lastForcedHz = hz;
                lastForcedAtMs = System.currentTimeMillis();
            }
        } else {
            // Failure clears dedupe: next event retries (Bug5), and
            // Writers already tried every fallback writer (Bug1).
            lastAppliedHz = -999;
        }
        return ok;
    }

    public static void refresh(Context c) {
        if (!foregroundPkg.isEmpty()) applyFor(c, foregroundPkg, true);
    }

    /**
     * 0.12.3 monitor reconcile: re-apply pkg's desired Hz when the
     * monitor sees desired != current, or the system keys were
     * changed outside MiraHz (Game Space / system reset). Forces
     * only when the same-Hz dedupe would otherwise skip the write
     * (hz already marked applied); a genuinely new Hz goes through
     * the normal dedupe/backoff path.
     */
    public static boolean reconcileApply(Context c, String pkg) {
        if (!Prefs.serviceOn(c)) return false;
        // 0.12.14: reconcile must not re-assert a popup's rate
        // over the forced app either (Usage branch reconciles
        // the candidate right after onForeground).
        if (popupGateHolds(c, pkg)) return true;
        int hz = desiredHz(c, pkg);
        return enqueue(c, pkg, hz, hz == lastAppliedHz, null);
    }

    /**
     * 0.12.3 usage rescue candidate: the most recently used app
     * that is not the tracked foreground, used after the tracked
     * foreground became foreground (or, when no foreground is
     * tracked yet, within the last 5 minutes). Returns null when
     * there is no such app. The monitor only rescues a candidate
     * whose desired Hz is forced (>0), confirmed over two checks,
     * so a popup or a stale pre-reboot app cannot steal the rate.
     */
    /** Per-app/category forced rate only, ignoring schedule/
     *  power/battery rules (rescue must not fire for every app
     *  just because a rule gives 60Hz, Chowkidar S6). */
    public static int forcedRateForApp(Context c, String pkg) {
        int app = Prefs.rateForApp(c, pkg);
        if (app > 0) return app;
        String catName = Prefs.categoryName(c, pkg);
        return catName != null ? Prefs.rateForCategory(c, catName) : 0;
    }

    /**
     * 0.12.8 popup-hold explicit rate: per-app rate, or a named
     * category rate (Games/Video/...). Before, only per-app
     * counted, so a game forced 120Hz via the Games CATEGORY
     * could itself be held as a "popup" over a forced previous
     * app (e.g. LogFox 90Hz) and never dispatch. "Others" is
     * excluded on purpose: a floating WhatsApp popup is an
     * Others app, and an Others rate must not let every popup
     * steal a game's rate. Transient-package classification
     * keeps its own per-app-only check (GameSpace helpers can
     * guess as Games and must stay transient).
     */
    public static int explicitRateForApp(Context c, String pkg) {
        int app = Prefs.rateForApp(c, pkg);
        if (app > 0) return app;
        String catName = Prefs.categoryName(c, pkg);
        if (catName == null || "Others".equals(catName)) return 0;
        return Prefs.rateForCategory(c, catName);
    }

    public static String usageRescueCandidate(Context c) {
        try {
            UsageStatsManager usm = (UsageStatsManager)
                    c.getSystemService(Context.USAGE_STATS_SERVICE);
            long now = System.currentTimeMillis();
            List<UsageStats> stats = usm.queryUsageStats(
                    UsageStatsManager.INTERVAL_DAILY, now - 600_000, now);
            if (stats == null) return null;
            long fgUsed = 0L;
            java.util.List<UsageStats> sorted =
                    new java.util.ArrayList<>(stats);
            sorted.sort((a, b) -> Long.compare(
                    b.getLastTimeUsed(), a.getLastTimeUsed()));
            for (UsageStats s : sorted) {
                if (s.getPackageName() != null
                        && s.getPackageName().equals(foregroundPkg)) {
                    fgUsed = Math.max(fgUsed, s.getLastTimeUsed());
                }
            }
            // Recency order, skipping own/transient/Auto apps: a
            // Game Space popup used after the game must not block
            // the game's rescue (Chowkidar round 2).
            for (UsageStats s : sorted) {
                String pkg = s.getPackageName();
                long used = s.getLastTimeUsed();
                if (pkg == null || used <= 0
                        || pkg.equals(foregroundPkg)
                        || pkg.equals(c.getPackageName())) continue;
                // Must be used after the tracked foreground became
                // foreground AND after the foreground app itself
                // was last used, and recently. Sorted newest
                // first, so a time-guard failure ends the search.
                // Empty foreground: foregroundSinceMs is process
                // start, so a pre-reboot app never rescues onto
                // the launcher.
                if (used <= foregroundSinceMs || used <= fgUsed
                        || now - used > 300_000L) {
                    return null;
                }
                if (isTransientForeground(c, pkg)) continue;
                if (forcedRateForApp(c, pkg) <= 0) continue;
                return pkg;
            }
            return null;
        } catch (Exception e) { return null; }
    }

    public static void serviceOff(Context c) { serviceOff(c, null); }

    public static void serviceOff(Context c, ApplyCallback cb) {
        // Invalidate everything queued so far, then restore Auto on
        // the lane in order (Bug3). Fast-writer order keeps OFF
        // immediate even when Wireless is disconnected (Bug2).
        GENERATION.incrementAndGet();
        List<ApplyCallback> dropped = new ArrayList<>();
        synchronized (PENDING_LOCK) {
            if (pending != null) {
                dropped.addAll(pending.callbacks);
                pending = null;
            }
        }
        for (ApplyCallback dcb : dropped) {
            try { dcb.onResult(false, 0); } catch (Exception ignored) {}
        }
        final Context app = c.getApplicationContext();
        final long genAtOff = GENERATION.get();
        Runnable off = () -> {
            // 0.11.7 OFF->ON race: recheck at execution time. If the
            // user turned Service back ON (or a newer OFF superseded
            // this one), this stale OFF must not apply Auto.
            if (genAtOff != GENERATION.get() || Prefs.serviceOn(app)) {
                EventLog.logThrottled(app, "I", "Engine",
                        "Stale Service OFF skipped (service back ON)",
                        "stale-off", 60_000L);
                if (cb != null) cb.onResult(false, 0);
                return;
            }
            lastAppliedHz = -999;
            currentHz = 0;
            boolean ok = Writers.applyServiceOff(app);
            noteApplyResult(ok);
            if (ok) EventLog.noteEngineChange(app, foregroundPkg, 0);
            EventLog.log(app, "I", "Engine",
                    "Service OFF, display restored to AUTO ok=" + ok
                            + " via " + Writers.lastWriter);
            if (cb != null) cb.onResult(ok, 0);
        };
        if (onLane()) off.run();
        else APPLY_EXEC.execute(off);
    }

    public static String usageForeground(Context c) {
        try {
            UsageStatsManager usm = (UsageStatsManager) c.getSystemService(Context.USAGE_STATS_SERVICE);
            long now = System.currentTimeMillis();
            List<UsageStats> stats = usm.queryUsageStats(
                    UsageStatsManager.INTERVAL_DAILY, now - 60_000, now);
            if (stats == null) return null;
            UsageStats best = null;
            for (UsageStats s : stats) {
                if (s.getLastTimeUsed() > 0
                        && (best == null || s.getLastTimeUsed() > best.getLastTimeUsed())) {
                    best = s;
                }
            }
            return best != null ? best.getPackageName() : null;
        } catch (Exception e) { return null; }
    }

    /**
     * 0.12.7: last activity-lifecycle event for pkg from
     * UsageEvents, as {type, timeMs}; {EV_NONE, 0} when unreadable.
     * This is the Usage Access popup signal: a floating window
     * over a game PAUSES the game (still visible), a real
     * fullscreen switch STOPs it, split-screen keeps both
     * RESUMED. General rule, no package list involved.
     */
    public static long[] usageLastEvent(Context c, String pkg) {
        long[] out = {PopupHold.EV_NONE, 0L};
        if (pkg == null || pkg.isEmpty()) return out;
        try {
            UsageStatsManager usm = (UsageStatsManager)
                    c.getSystemService(Context.USAGE_STATS_SERVICE);
            long now = System.currentTimeMillis();
            UsageEvents events = usm.queryEvents(now - 600_000L, now);
            if (events == null) return out;
            UsageEvents.Event e = new UsageEvents.Event();
            while (events.hasNextEvent()) {
                events.getNextEvent(e);
                int t = e.getEventType();
                if ((t == PopupHold.EV_RESUMED || t == PopupHold.EV_PAUSED
                        || t == PopupHold.EV_STOPPED)
                        && pkg.equals(e.getPackageName())
                        && e.getTimeStamp() >= out[1]) {
                    out[0] = t;
                    out[1] = e.getTimeStamp();
                }
            }
        } catch (Exception ignored) {}
        return out;
    }

    /** Throttled popup-hold log (any app, either engine). */
    public static void notePopupHold(Context c, String pkg, String prev,
                                     String engine) {
        EventLog.logThrottled(c, "I", "Engine",
                "Popup " + pkg + " over " + prev + " (" + engine
                        + "), holding " + (currentHz <= 0
                        ? "Auto" : currentHz + "Hz"),
                "popup-hold:" + engine + ":" + pkg + ":" + prev,
                600_000L);
    }

    public static boolean hasUsageAccess(Context c) {
        try {
            UsageStatsManager usm = (UsageStatsManager) c.getSystemService(Context.USAGE_STATS_SERVICE);
            long now = System.currentTimeMillis();
            List<UsageStats> stats = usm.queryUsageStats(
                    UsageStatsManager.INTERVAL_DAILY, now - 86_400_000, now);
            return stats != null && !stats.isEmpty();
        } catch (Exception e) { return false; }
    }

    public static void startMonitor(Context c) {
        try {
            c.startForegroundService(new Intent(c,
                    Class.forName("com.rrs.dravion.services.ForegroundDetectorService")));
        } catch (Exception e) {
            EventLog.log(c, "W", "Engine",
                    "Monitor start failed " + e.getClass().getSimpleName() + " " + e.getMessage());
        }
    }

    public static void stopMonitor(Context c) {
        try {
            c.stopService(new Intent(c,
                    Class.forName("com.rrs.dravion.services.ForegroundDetectorService")));
        } catch (Exception ignored) {}
    }
}
