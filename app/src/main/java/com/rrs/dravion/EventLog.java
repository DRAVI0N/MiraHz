package com.rrs.dravion;

import android.content.Context;

import java.io.File;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.LinkedBlockingQueue;

/**
 * Event log (event.log, 2MB cap, diag prefs).
 * 0.12.3: lines carry date+time (yyyy-MM-dd HH:mm:ss) so a
 * multi-day export reads clearly; old time-only lines still
 * parse. Trim always cuts at a line boundary, and an identical
 * line repeated within 10s is written once (hold-log spam).
 * 0.11.7: writes run on one background writer thread fed by a FIFO
 * queue, so log() never blocks the main thread and order is
 * preserved. Trim runs there too. Diagnostics "Last change"
 * (diag fg/req/time) updates only on a real engine/rate change via
 * noteEngineChange(), not on every log line.
 */
public final class EventLog {
    private EventLog() {}

    private static final ThreadLocal<SimpleDateFormat> FMT =
            ThreadLocal.withInitial(() -> new SimpleDateFormat(
                    "yyyy-MM-dd HH:mm:ss", Locale.US));
    private static final java.util.LinkedHashMap<String, Long> RECENT_LINES =
            new java.util.LinkedHashMap<>();
    private static final ConcurrentHashMap<String, Long> THROTTLE = new ConcurrentHashMap<>();
    private static final LinkedBlockingQueue<Runnable> QUEUE =
            new LinkedBlockingQueue<>(2000);
    private static volatile Thread writerThread;

    private static void ensureWriter() {
        Thread t = writerThread;
        if (t != null && t.isAlive()) return;
        synchronized (EventLog.class) {
            t = writerThread;
            if (t != null && t.isAlive()) return;
            t = new Thread(() -> {
                while (true) {
                    try {
                        Runnable r = QUEUE.take();
                        try { r.run(); } catch (Throwable ignored) {}
                    } catch (InterruptedException e) { return; }
                }
            }, "mirahz-eventlog");
            t.setDaemon(true);
            writerThread = t;
            t.start();
        }
    }

    private static void enqueue(Runnable r) {
        ensureWriter();
        while (!QUEUE.offer(r)) QUEUE.poll();
    }

    public static void logThrottled(Context c, String level, String tag, String msg,
                                    String key, long minIntervalMs) {
        // Battery switch OFF: no queue, no file IO at all.
        if (!Prefs.battOn(c, Prefs.BATT_EVENT_LOG)) return;
        long now = System.currentTimeMillis();
        Long last = THROTTLE.get(key);
        if (last != null && now - last < minIntervalMs) return;
        THROTTLE.put(key, now);
        if (THROTTLE.size() > 128) THROTTLE.clear();
        log(c, level, tag, msg);
    }

    public static void log(Context c, String level, String tag, String msg) {
        // Battery switch OFF: log lines are dropped before any
        // dedupe/queue/file work, and noteEngineChange writes
        // nothing either. Only the crash card (prefs) still
        // saves. read()/clear()/flush() stay available.
        if (!Prefs.battOn(c, Prefs.BATT_EVENT_LOG)) return;
        try {
            // 0.12.3 duplicate suppression: the same line again
            // within 10s adds no information (popup-hold spam).
            String key = level + "|" + tag + "|" + msg;
            long nowMs = System.currentTimeMillis();
            synchronized (RECENT_LINES) {
                Long last = RECENT_LINES.get(key);
                if (last != null && nowMs - last < 10_000L) return;
                RECENT_LINES.put(key, nowMs);
                while (RECENT_LINES.size() > 64) {
                    RECENT_LINES.remove(
                            RECENT_LINES.keySet().iterator().next());
                }
            }
            String clean = msg.replace("\n", " ");
            if (clean.length() > 1000) clean = clean.substring(0, 1000);
            String line = FMT.get().format(new Date()) + " " + level + " " + tag + " " + clean + "\n";
            Context app = c.getApplicationContext();
            enqueue(() -> writeLine(app, line));
        } catch (Exception ignored) {}
    }

    private static void writeLine(Context app, String line) {
        try {
            File f = new File(app.getFilesDir(), "event.log");
            try (FileOutputStream os = new FileOutputStream(f, true)) {
                os.write(line.getBytes(StandardCharsets.UTF_8));
            }
            // Auto-trim: past 2MB the oldest entries delete
            // themselves, keeping the newest ~1MB. Byte-accurate
            // (non-ASCII safe) and cut at a line boundary, never
            // mid-line, so the first kept line parses cleanly
            // and the newest entry always survives.
            if (f.length() > 2_000_000) {
                byte[] tail = readTailBytes(f, 1_000_000);
                // First kept line starts after the first newline.
                // Normal lines are ~1KB capped, so search only the
                // first 8KB: no newline there means a corrupt
                // giant line, keep the raw tail (newest survives)
                // instead of cutting to zero bytes.
                int cut = 0;
                int search = Math.min(tail.length, 8192);
                while (cut < search && tail[cut] != '\n') cut++;
                if (cut < search) cut++;
                else cut = 0;
                try (FileOutputStream os = new FileOutputStream(f, false)) {
                    os.write(tail, cut, tail.length - cut);
                }
            }
        } catch (Exception ignored) {}
    }

    /** Only a real engine/rate change moves Diagnostics "Last change". */
    public static void noteEngineChange(Context c, String pkg, int hz) {
        // Event log switch OFF means nothing is written, including
        // this Diagnostics "Last change" prefs write.
        if (!Prefs.battOn(c, Prefs.BATT_EVENT_LOG)) return;
        try {
            Context app = c.getApplicationContext();
            String time = FMT.get().format(new Date());
            enqueue(() -> {
                try {
                    Prefs.diag(app).edit().putString("fg", pkg != null ? pkg : "")
                            .putInt("req", hz).putString("time", time).apply();
                } catch (Exception ignored) {}
            });
        } catch (Exception ignored) {}
    }

    /** Wait until queued writes land (Diagnostics read / clear). */
    public static void flush() {
        // Crash on the writer thread itself: waiting would deadlock
        // (the latch can only run on this thread) and delay the
        // previous handler / process kill, so return at once.
        if (Thread.currentThread() == writerThread) return;
        try {
            java.util.concurrent.CountDownLatch latch =
                    new java.util.concurrent.CountDownLatch(1);
            enqueue(latch::countDown);
            latch.await(3, java.util.concurrent.TimeUnit.SECONDS);
        } catch (Exception ignored) {}
    }

    public static String read(Context c) {
        flush();
        try { return readText(new File(c.getFilesDir(), "event.log")); }
        catch (Exception e) { return ""; }
    }

    public static void clear(Context c) {
        Context app = c.getApplicationContext();
        enqueue(() -> {
            try {
                try (FileOutputStream os = new FileOutputStream(
                        new File(app.getFilesDir(), "event.log"), false)) {
                    os.write(new byte[0]);
                }
            } catch (Exception ignored) {}
        });
        flush();
        THROTTLE.clear();
        synchronized (RECENT_LINES) { RECENT_LINES.clear(); }
        Prefs.diag(c).edit().remove("log").remove("err")
                .remove("last_theme_sig").remove("last_pull_ms").apply();
    }

    /** Last maxBytes of the file (never the head: a >4MB file
     *  must keep its newest entries, Chowkidar log edge). */
    private static byte[] readTailBytes(File f, int maxBytes) throws Exception {
        long len = f.length();
        int want = (int) Math.min(len, maxBytes);
        byte[] buf = new byte[want];
        try (java.io.RandomAccessFile raf =
                     new java.io.RandomAccessFile(f, "r")) {
            raf.seek(len - want);
            raf.readFully(buf);
        }
        return buf;
    }

    private static String readText(File f) throws Exception {
        byte[] buf = readTailBytes(f, 4_000_000);
        String text = new String(buf, StandardCharsets.UTF_8);
        if (f.length() > buf.length) {
            // Seeked into the middle: drop the partial first line.
            int cut = text.indexOf('\n');
            if (cut >= 0) text = text.substring(cut + 1);
        }
        return text;
    }
}
