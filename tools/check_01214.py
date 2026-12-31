#!/usr/bin/env python3
"""MiraHz 0.12.14 checker + PERMANENT popup-flip regression test.

User orders 2027-01-01 (phone proof: YouTube Music popup over
Free Fire Max applied Auto 01:52:02, watchdog rescued 120Hz
01:52:03, flip drops game to 60fps; Diagnostics popup itself
also dragged panel to 60):
1) PERMANENT: a popup/floating app is never counted as
   foreground while a forced-rate app is behind it. Popup
   arriving must produce NO Auto/rate write and no foreground
   change, on Accessibility AND Usage engines, any popup app.
   Watchdog rescue is backup only. This test must run on every
   future build: popup Auto write = FAIL.
2) MiraHz's own window votes the held rate over a forced app,
   Auto normally. Other apps' popups honestly cannot be voted.
Usage: check_01214.py [project_root] [apk_path]
"""
import pathlib
import re
import subprocess
import sys
import tempfile
import zipfile

root = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else '.')
apk = sys.argv[2] if len(sys.argv) > 2 else None
J = 'app/src/main/java/com/rrs/dravion/'


def read(p):
    f = root / p
    return f.read_text(errors='ignore') if f.exists() else ''


src_files = list((root / 'app/src').rglob('*'))
src_all = '\n'.join(
    f.read_text(errors='ignore') for f in src_files if f.is_file()
    and f.suffix in ('.kt', '.java', '.xml'))
code = re.sub(r'/\*.*?\*/', '', src_all, flags=re.S)
code = re.sub(r'//[^\n]*', '', code)

popup = read(J + 'PopupHold.java')
window = read(J + 'WindowRate.java')
engine = read(J + 'Engine.java')
a11y = read(J + 'services/DravionAccessibilityService.java')
monitor = read(J + 'services/ForegroundDetectorService.java')
overlay = read(J + 'services/DravionRateOverlayService.java')
sheets = read(J + 'compose/Sheets.kt')
diag = read(J + 'compose/DiagnosticsScreen.kt')
gradle = read('app/build.gradle')
buildsh = read('build-manual.sh')

checks = {}
checks['version 0.12.14 gradle+buildsh'] = (
    'versionName "0.12.14"' in gradle and 'VERSION=0.12.14' in buildsh)
checks['package/target/min/vc unchanged'] = all(x in gradle for x in [
    'applicationId "com.rrs.dravion"', 'minSdk 30', 'targetSdk 22',
    'versionCode 2147483647'])
checks['source zip ships this checker'] = 'tools/check_01214.py' in buildsh
# Categories.java legitimately lists app packages for category
# guessing; the popup logic itself must stay package-agnostic.
_popup_code = '\n'.join(re.sub(r'//[^\n]*', '', re.sub(
    r'/\*.*?\*/', '', x, flags=re.S))
    for x in [popup, engine, a11y, monitor])
checks['no popup app hardcode in popup logic'] = not re.search(
    r'youtube|morphe|freefire', _popup_code, re.I)
checks['0.12.13 crash class: zero clearFocus calls'] = (
    'clearFocus' not in code and 'LocalFocusManager' not in code)

# --- PERMANENT flip regression: run the REAL PopupHold logic ---
harness = r'''
import com.rrs.dravion.PopupHold;
import com.rrs.dravion.PopupHold.Decision;
public class FlipTest {
    static int fails = 0;
    static void eq(String name, Object got, Object want) {
        if (!got.equals(want)) {
            System.out.println("FAIL " + name + " got=" + got
                    + " want=" + want);
            fails++;
        } else {
            System.out.println("ok " + name + " = " + got);
        }
    }
    // Simulate an engine sequence: DISPATCH = rate write happens
    // (Auto for a popup = the flip). Popup steps must never
    // dispatch; foreground stays the forced game throughout.
    public static void main(String[] a) {
        int gameHz = 120, popupExplicit = 0;
        // Accessibility: popup sizes over fullscreen game.
        for (int pct : new int[]{20, 40, 60, 70, 84}) {
            eq("a11y popup " + pct + "% over game100",
               PopupHold.accessibilityEvent(pct, 100, gameHz,
                       popupExplicit, 100),
               Decision.HOLD);
        }
        // Popup with full-screen bounds, game still behind.
        eq("a11y popup100 over game100",
           PopupHold.accessibilityEvent(100, 100, gameHz, 0, 100),
           Decision.HOLD);
        eq("a11y recheck popup100 over game100 attempt99",
           PopupHold.accessibilityRecheck(100, 100, gameHz, 0, 99, 100),
           Decision.HOLD);
        // Popup over shrunk-reported game, overlapping (old
        // 70%-ratio split rule dispatched this = flip).
        eq("a11y popup50 over game70 overlap100",
           PopupHold.accessibilityEvent(50, 70, gameHz, 0, 100),
           Decision.HOLD);
        eq("a11y popup60 over game100 recheck long chat",
           PopupHold.accessibilityRecheck(60, 100, gameHz, 0, 999, 100),
           Decision.HOLD);
        // Unknown bounds: defer, never blind Auto.
        eq("a11y unknown popup over game",
           PopupHold.accessibilityEvent(-1, 100, gameHz, 0, -1),
           Decision.DEFER);
        // Usage: lifecycle signals at popup arrival (t=0).
        long t0 = 1_000_000L;
        eq("usage PAUSED popup",
           PopupHold.usageSwitch(PopupHold.EV_PAUSED, gameHz, 0, t0, t0),
           Decision.HOLD);
        eq("usage RESUMED both (freeform popup)",
           PopupHold.usageSwitch(PopupHold.EV_RESUMED, gameHz, 0, t0, t0),
           Decision.HOLD);
        eq("usage RESUMED both, 60s later still no flip",
           PopupHold.usageSwitch(PopupHold.EV_RESUMED, gameHz, 0,
                   t0, t0 + 60_000L),
           Decision.HOLD);
        eq("usage STOPPED at arrival (lag) defers, no write",
           PopupHold.usageSwitch(PopupHold.EV_STOPPED, gameHz, 0, t0, t0),
           Decision.DEFER);
        eq("usage STOPPED inside grace defers",
           PopupHold.usageSwitch(PopupHold.EV_STOPPED, gameHz, 0,
                   t0, t0 + PopupHold.STOPPED_CONFIRM_MS - 1),
           Decision.DEFER);
        eq("usage no-events at arrival defers",
           PopupHold.usageSwitch(PopupHold.EV_NONE, gameHz, 0, t0, t0),
           Decision.DEFER);
        // Chowkidar R1 Bug 1: overlap 10/25/49 is popup, not split.
        for (int ov : new int[]{10, 25, 49}) {
            eq("a11y nakli split 50/50 overlap" + ov,
               PopupHold.accessibilityEvent(50, 50, gameHz, 0, ov),
               Decision.HOLD);
        }
        eq("a11y split 50/50 overlap5 divider",
           PopupHold.accessibilityEvent(50, 50, gameHz, 0, 5),
           Decision.DISPATCH);
        // Chowkidar R1 Bug 2: full-bounds popup over prev 75-84.
        eq("a11y popup90 over game84 overlap100",
           PopupHold.accessibilityEvent(90, 84, gameHz, 0, 100),
           Decision.HOLD);
        eq("a11y recheck popup100 over game84 overlap84",
           PopupHold.accessibilityRecheck(100, 84, gameHz, 0, 3, 84),
           Decision.HOLD);
        eq("a11y fullscreen100 over split-game60 overlap60",
           PopupHold.accessibilityEvent(100, 60, gameHz, 0, 60),
           Decision.DISPATCH);
        // Chowkidar R1 Bug 3: STOPPED late arrival, grace from
        // STOPPED first-seen, not candidate age.
        eq("usage STOPPED late at t0+10s defers",
           PopupHold.usageSwitch(PopupHold.EV_STOPPED, gameHz, 0,
                   t0, t0 + 10_000L, t0 + 10_000L),
           Decision.DEFER);
        eq("usage STOPPED late + grace dispatches",
           PopupHold.usageSwitch(PopupHold.EV_STOPPED, gameHz, 0,
                   t0, t0 + 10_000L + PopupHold.STOPPED_CONFIRM_MS,
                   t0 + 10_000L),
           Decision.DISPATCH);
        // Real switches still dispatch.
        eq("a11y fullscreen switch, game gone",
           PopupHold.accessibilityEvent(100, -1, gameHz, 0, -1),
           Decision.DISPATCH);
        eq("a11y fullscreen switch, game shrunk",
           PopupHold.accessibilityEvent(100, 40, gameHz, 0, 0),
           Decision.DISPATCH);
        eq("a11y true split 50/50 no overlap",
           PopupHold.accessibilityEvent(50, 50, gameHz, 0, 0),
           Decision.DISPATCH);
        eq("a11y true split 40/60 no overlap",
           PopupHold.accessibilityEvent(40, 60, gameHz, 0, 0),
           Decision.DISPATCH);
        eq("usage STOPPED persisted past grace = real switch",
           PopupHold.usageSwitch(PopupHold.EV_STOPPED, gameHz, 0,
                   t0, t0 + PopupHold.STOPPED_CONFIRM_MS),
           Decision.DISPATCH);
        eq("usage no-events past confirm = dispatch (backstop)",
           PopupHold.usageSwitch(PopupHold.EV_NONE, gameHz, 0,
                   t0, t0 + PopupHold.USAGE_CONFIRM_MS),
           Decision.DISPATCH);
        // Explicit rate always wins; nothing forced = normal.
        eq("explicit popup rate wins",
           PopupHold.accessibilityEvent(40, 100, gameHz, 90, 100),
           Decision.DISPATCH);
        eq("explicit usage wins",
           PopupHold.usageSwitch(PopupHold.EV_PAUSED, gameHz, 90, t0, t0),
           Decision.DISPATCH);
        eq("prev Auto: normal switch",
           PopupHold.accessibilityEvent(40, 100, 0, 0, 100),
           Decision.DISPATCH);
        // MiraHz own-window vote.
        eq("window vote held 120 over game",
           PopupHold.windowVoteHz(true, "game", "com.rrs.dravion",
                   120, 0), 120);
        eq("window vote held 90 not panel max",
           PopupHold.windowVoteHz(true, "game", "com.rrs.dravion",
                   90, 0), 90);
        eq("window vote normal Auto",
           PopupHold.windowVoteHz(true, "com.rrs.dravion",
                   "com.rrs.dravion", 0, 0), 0);
        eq("window vote own explicit wins",
           PopupHold.windowVoteHz(true, "game", "com.rrs.dravion",
                   120, 60), 60);
        eq("window vote service off Auto",
           PopupHold.windowVoteHz(false, "game", "com.rrs.dravion",
                   120, 0), 0);
        eq("window vote foreground Auto app",
           PopupHold.windowVoteHz(true, "chat", "com.rrs.dravion",
                   0, 0), 0);
        System.out.println(fails == 0 ? "FLIP_TEST_PASS"
                : "FLIP_TEST_FAIL " + fails);
        if (fails > 0) System.exit(1);
    }
}
'''
flip_ok = False
flip_out = ''
try:
    with tempfile.TemporaryDirectory() as td:
        td = pathlib.Path(td)
        (td / 'FlipTest.java').write_text(harness)
        javac = subprocess.run(
            ['javac', '-d', str(td),
             str(root / (J + 'PopupHold.java')),
             str(td / 'FlipTest.java')],
            capture_output=True, text=True, timeout=120)
        if javac.returncode != 0:
            flip_out = javac.stdout + javac.stderr
        else:
            run = subprocess.run(
                ['java', '-cp', str(td), 'FlipTest'],
                capture_output=True, text=True, timeout=60)
            flip_out = run.stdout + run.stderr
            flip_ok = run.returncode == 0 and 'FLIP_TEST_PASS' in flip_out
except Exception as e:  # javac/java missing = cannot prove = fail
    flip_out = 'harness error: %r' % (e,)
print(flip_out)
checks['PERMANENT flip regression (real PopupHold JVM test)'] = flip_ok

# --- Engine gate on every dispatch path ---
checks['Engine popup gate exists'] = 'popupGateHolds' in engine
checks['gate in onForeground before setForegroundPkg'] = (
    engine.index('popupGateHolds(c, pkg)')
    < engine.index('setForegroundPkg(pkg);\n        // A real announcement'))
checks['gate in reconcileApply'] = (
    'if (popupGateHolds(c, pkg)) return true;' in engine)
checks['gate uses window evidence + overlap'] = all(x in engine for x in [
    'windowPercentsOf(pkg, prev)', 'POPUP_OVERLAP_PCT',
    'explicitRateForApp(c, pkg) > 0'])
checks['held popup reports success-holding, fg unchanged'] = (
    'if (popupGateHolds(c, pkg)) {\n            if (cb != null)'
    ' cb.onResult(true, currentHz);' in engine)

# --- Both engines hold first ---
checks['a11y passes overlap to decisions'] = (
    a11y.count('pct[2]') >= 2 and 'windowPercentsOf' in a11y)
checks['a11y overlap computed from bounds'] = (
    'setIntersect(eventBounds, prevBounds)' in a11y)
checks['usage window evidence before lifecycle'] = (
    monitor.index('windowPercentsOf(pkg, fg)')
    < monitor.index('PopupHold.usageSwitch('))
checks['usage split/fullscreen proof dispatches'] = all(
    x in monitor for x in ['isSplitScreen(pct[0], pct[1], pct[2])',
                           'pct[0] >= PopupHold.FULLSCREEN_PCT'])
checks['usage PAUSED/RESUMED never ages to NONE flip'] = (
    'popupPrevEvent != PopupHold.EV_RESUMED' in monitor)
checks['watchdog rescue still present (backup)'] = (
    'watchdogRescue()' in monitor and 'shouldRescue' in popup)

# --- MiraHz own-window vote everywhere ---
acts = ['TabActivity', 'CategoryDetailActivity', 'TutorialActivity',
        'DiagnosticsActivity', 'SettingsActivity',
        'PermissionsActivity']
for name in acts:
    s = read(J + 'views/%s.java' % name)
    checks['%s votes + ticker' % name] = all(x in s for x in [
        'WindowRate.apply(this)', 'WindowRate.resume(this)',
        'WindowRate.pause(this)'])
checks['no blanket panel-max vote left'] = (
    'preferredRefreshRate = 120' not in code
    and 'request120(this)' not in code)
checks['WindowRate both attrs same rate or cleared'] = all(
    x in window for x in ['preferredDisplayModeId = wantModeId',
                          'preferredRefreshRate = wantRate',
                          'float wantRate = 0f', 'int wantModeId = 0'])
checks['WindowRate same-resolution mode pick'] = (
    'getPhysicalWidth() != cur.getPhysicalWidth()' in window)
checks['WindowRate ticker follows hold changes'] = (
    'TICK_MS = 700L' in window and 'WeakHashMap' in window)
checks['overlay pill votes'] = (
    'applyToLayoutParams' in overlay and 'updateWindowVote()' in overlay)
checks['sheet dialog votes'] = 'DialogWindowProvider' in sheets
checks['backup dialog votes'] = (
    'WindowRate.applyToWindow(activity, dialog.window)' in sheets)
main_screen = read(J + 'compose/MainScreen.kt')
settings_screen = read(J + 'compose/SettingsScreen.kt')
checks['MainScreen sheet votes (R1 Bug 4)'] = (
    'DialogWindowProvider' in main_screen
    and 'WindowRate.applyToWindow(context, provider.window)'
    in main_screen)
checks['TimePicker windows vote (R1 Bug 4)'] = (
    settings_screen.count(
        'WindowRate.applyToWindow(c, picker.window)') == 2)
checks['own vote explicit only, no Others drag (R1 Bug 5)'] = (
    'explicitRateForApp(c, own)' in window
    and 'Engine.desiredHz(c, own));' not in window)
checks['vote attrs exact-or-rate-only, no next-up (R1 Bug 6)'] = (
    'voteAttrs' in window and 'pickMode' not in window)
checks['STOPPED clock from first-seen (R1 Bug 3)'] = (
    'popupStoppedSinceMs' in monitor
    and 'stoppedSinceMs' in popup)
checks['honest limit in Diagnostics + log'] = (
    "another app's popup (WhatsApp, GameSpace) may" in diag
    and "other apps' popups may" in window)

# --- APK ---
if apk:
    try:
        with zipfile.ZipFile(apk) as z:
            names = z.namelist()
            dex = b''.join(z.read(n) for n in names
                           if re.fullmatch(r'classes\d*\.dex', n))
        checks['APK dex has WindowRate+PopupHold'] = (
            b'WindowRate' in dex and b'PopupHold' in dex
            and b'windowVoteHz' in dex and b'popupGateHolds' in dex)
        checks['APK has native libs'] = any(
            n.endswith('.so') for n in names)
    except Exception as e:
        checks['APK readable (%r)' % (e,)] = False

failed = [k for k, v in checks.items() if not v]
for k, v in checks.items():
    print(('PASS ' if v else 'FAIL ') + k)
print('RESULT %d/%d %s' % (len(checks) - len(failed), len(checks),
                           'PASS' if not failed else 'FAIL ' + str(failed)))
sys.exit(1 if failed else 0)
