package com.rrs.dravion;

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
    public static volatile int currentHz = 0;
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
        if (r.getBoolean("power_on", false)) {
            BatteryManager bm = (BatteryManager) c.getSystemService(Context.BATTERY_SERVICE);
            int lvl = bm.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY);
            if (lvl >= 0 && lvl <= r.getInt("power_thresh", 20)) return Prefs.nearestValidHz(r.getInt("power_hz", 60)) == 0 ? 60 : Prefs.nearestValidHz(r.getInt("power_hz", 60));
        }
        if (Prefs.ui(c).getBoolean("batteryEnabled", false)) {
            BatteryManager bm = (BatteryManager) c.getSystemService(Context.BATTERY_SERVICE);
            int lvl = bm.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY);
            String raw = Prefs.ui(c).getString("batteryLevel", "15");
            int th = 15;
            try { th = Integer.parseInt(raw != null ? raw : "15"); } catch (Exception ignored) {}
            if (lvl >= 0 && lvl <= th) return 60;
        }
        if (r.getBoolean("sched_on", false)) {
            Calendar cal = Calendar.getInstance();
            int now = cal.get(Calendar.HOUR_OF_DAY) * 60 + cal.get(Calendar.MINUTE);
            int s = r.getInt("sched_start", 1320);
            int e = r.getInt("sched_end", 420);
            boolean inside = s <= e ? (now >= s && now < e) : (now >= s || now < e);
            if (inside) { int v = Prefs.nearestValidHz(r.getInt("sched_hz", 60)); return v == 0 ? 60 : v; }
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
        EventLog.logThrottled(c, "I", "Engine",
                "Popup/transient " + pkg + " ignored, holding " + prev
                        + " " + (currentHz <= 0 ? "Auto" : currentHz + "Hz"),
                "transient-hold:" + pkg, 60_000L);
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
        boolean changed = !pkg.equals(foregroundPkg);
        foregroundPkg = pkg;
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
        if (!force && hz == lastAppliedHz) {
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
                boolean ok = applyNow(p.ctx, p.pkg, p.hz, p.force, p.gen);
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
        if (!force && hz == lastAppliedHz) { lastAppliedPkg = pkg; return true; }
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
