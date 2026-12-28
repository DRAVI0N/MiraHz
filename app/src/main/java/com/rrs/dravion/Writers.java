package com.rrs.dravion;

import android.content.Context;

import com.rrs.dravion.shizuku.ShizukuShell;
import com.rrs.dravion.wireless.DravionWireless;

/**
 * Writer selection + fallback.
 *
 * Bug1: a shell writer only counts as applied when rc==0 AND the
 * settings readback proves the keys hold the requested values;
 * otherwise the next writer is tried (dedupe never locks fallback out).
 * Bug19: shell() respects the chosen writer order and falls back on
 * rc!=0. Bug22: no-writer / failure logs are throttled.
 * CONTRACT aliases writerReady() and chosenShell() kept.
 */
public final class Writers {
    private Writers() {}
    /** Writer that actually applied last (for truthful Engine log). */
    public static volatile String lastWriter = null;
    private static volatile String lastFallbackKey = "";

    /** Bounded wireless connect budget on the apply lane (Bug2). */
    static final long APPLY_WIRELESS_BUDGET_MS = 6_000L;

    public static String readyName(Context c) {
        if ("wireless".equals(Prefs.writer(c)) && DravionWireless.isConnected()) return "Wireless";
        if ("shizuku".equals(Prefs.writer(c)) && ShizukuShell.ready(c)) return "Shizuku";
        if (RateWriter.canWrite(c)) return "Modify";
        if (DravionWireless.isConnected()) return "Wireless";
        if (ShizukuShell.ready(c)) return "Shizuku";
        return null;
    }

    /** CONTRACT alias for {@link #readyName(Context)}. */
    public static String writerReady(Context c) { return readyName(c); }

    /**
     * General shell (animation scale, overlay panel, backup): respects
     * the chosen writer first (Bug19), falls back to the other shell
     * writer when the first returns null or rc!=0. Wireless is only
     * used when already connected here — this never starts a wireless
     * connection by itself (overlay panel rule); rate apply() is the
     * path that may reconnect, with a bounded budget.
     */
    public static ShellResult shell(Context c, String cmd) {
        boolean wirelessFirst = !"shizuku".equals(Prefs.writer(c));
        ShellResult first = null;
        for (int i = 0; i < 2; i++) {
            boolean useWireless = (i == 0) == wirelessFirst;
            ShellResult r = null;
            if (useWireless) {
                if (DravionWireless.isConnected()) r = DravionWireless.shell(c, cmd);
            } else {
                if (ShizukuShell.ready(c)) r = ShizukuShell.shell(c, cmd);
            }
            if (r == null) continue;
            // 0.11.7: rc=0 with garbage/empty output on a readback-style
            // command is not proof; try the other writer before trusting.
            if (r.rc == 0 && looksGarbage(cmd, r.out)) {
                if (first == null) first = r;
                continue;
            }
            if (r.rc == 0) {
                if (first != null) {
                    EventLog.logThrottled(c, "I", "Writer",
                            "Shell fallback writer applied after rc=" + first.rc,
                            "shell-fallback", 60_000L);
                }
                return r;
            }
            if (first == null) first = r;
        }
        return first;
    }

    /** Readback commands must return parseable lines, not garbage. */
    private static boolean looksGarbage(String cmd, String out) {
        if (cmd == null || !cmd.contains("settings get")) return false;
        if (out == null || out.trim().isEmpty()) return true;
        for (String line : out.trim().split("\n")) {
            String t = line.trim();
            if (t.equals("null")) continue;
            try { Float.parseFloat(t); } catch (Exception e) { return true; }
        }
        return false;
    }

    /** CONTRACT alias for {@link #shell(Context, String)}. */
    public static ShellResult chosenShell(Context c, String cmd) { return shell(c, cmd); }

    private static boolean shellApplyOk(Context c, int hz, ShellResult r, String writer) {
        if (r == null) return false;
        if (r.rc != 0) {
            EventLog.logThrottled(c, "W", "Writer",
                    writer + " shell rc=" + r.rc + " for "
                            + (hz <= 0 ? "Auto" : hz + "Hz") + ", trying fallback writer",
                    "shell-rc:" + writer + ":" + r.rc + ":" + hz, 60_000L);
            return false;
        }
        if (!RateWriter.verifyShellReadback(c, hz, r.out)) {
            EventLog.logThrottled(c, "W", "Writer",
                    writer + " readback mismatch for "
                            + (hz <= 0 ? "Auto" : hz + "Hz")
                            + " out=" + (r.out != null ? r.out.trim().replace("\n", ",") : "null")
                            + ", trying fallback writer",
                    "shell-readback:" + writer + ":" + hz, 60_000L);
            return false;
        }
        return true;
    }

    public static boolean apply(Context c, int hz) {
        String chosen = Prefs.writer(c);
        String[] order;
        if ("wireless".equals(chosen)) order = new String[]{"wireless", "modify", "shizuku"};
        else if ("shizuku".equals(chosen)) order = new String[]{"shizuku", "modify", "wireless"};
        else order = new String[]{"modify", "wireless", "shizuku"};
        return applyInOrder(c, hz, chosen, order, true);
    }

    /**
     * Service OFF (Bug2): Auto must land immediately. Fast writers
     * first (Modify direct, already-connected Wireless, ready
     * Shizuku); a wireless reconnect attempt is only the last resort
     * and stays bounded, so OFF never waits minutes on connect rounds.
     */
    public static boolean applyServiceOff(Context c) {
        String[] order = DravionWireless.isConnected()
                ? new String[]{"modify", "wireless", "shizuku"}
                : new String[]{"modify", "shizuku", "wireless"};
        return applyInOrder(c, 0, Prefs.writer(c), order, false); // OFF: no wireless reconnect/auto-enable
    }

    private static boolean applyInOrder(Context c, int hz, String chosen,
                                        String[] order, boolean allowWirelessConnect) {
        for (String w : order) {
            boolean ok;
            switch (w) {
                case "modify":
                    ok = RateWriter.canWrite(c) && RateWriter.applyDirect(c, hz);
                    break;
                case "wireless":
                    // Chosen Wireless must attempt reconnect (plain 5555
                    // first, works Wi-Fi on or off) even when the socket
                    // dropped; isConnected-only skipped it forever and
                    // fell back to Modify on every dispatch. The attempt
                    // is bounded (Bug2) so the apply lane cannot block
                    // for minutes and stale Hz are coalesced by Engine.
                    ok = (DravionWireless.isConnected()
                            || (allowWirelessConnect
                                    && "wireless".equals(chosen)
                                    && DravionWireless.isPaired(c)))
                            && shellApplyOk(c, hz,
                                    DravionWireless.shell(c, RateWriter.shellCmd(c, hz),
                                            APPLY_WIRELESS_BUDGET_MS),
                                    "Wireless");
                    break;
                default:
                    ok = ShizukuShell.ready(c)
                            && shellApplyOk(c, hz,
                                    ShizukuShell.shell(c, RateWriter.shellCmd(c, hz)),
                                    "Shizuku");
                    break;
            }
            if (ok) {
                lastWriter = w;
                if (!w.equals(chosen)) {
                    String key = chosen + ">" + w + ":" + hz;
                    if (!key.equals(lastFallbackKey)) {
                        lastFallbackKey = key;
                        EventLog.log(c, "I", "Writer", "Fallback writer " + w + " applied "
                                + (hz <= 0 ? "Auto" : hz + "Hz"));
                    }
                } else {
                    lastFallbackKey = "";
                }
                return true;
            }
        }
        // Bug22: retry happens on the next foreground event, but the
        // log line is throttled so a dead-writer state cannot spam.
        EventLog.logThrottled(c, "W", "Writer",
                "No writer ready (Modify=" + RateWriter.canWrite(c)
                        + " Wireless=" + DravionWireless.isConnected()
                        + " Shizuku=" + ShizukuShell.ready(c) + ")",
                "no-writer", 60_000L);
        return false;
    }
}
