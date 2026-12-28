package com.rrs.dravion;

import android.content.Context;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.LinkedBlockingQueue;

/**
 * Event log (event.log, 2MB cap, diag prefs).
 * 0.11.7: writes run on one background writer thread fed by a FIFO
 * queue, so log() never blocks the main thread and order is
 * preserved. Trim runs there too. Diagnostics "Last change"
 * (diag fg/req/time) updates only on a real engine/rate change via
 * noteEngineChange(), not on every log line.
 */
public final class EventLog {
    private EventLog() {}

    private static final ThreadLocal<SimpleDateFormat> FMT =
            ThreadLocal.withInitial(() -> new SimpleDateFormat("HH:mm:ss", Locale.US));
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
        long now = System.currentTimeMillis();
        Long last = THROTTLE.get(key);
        if (last != null && now - last < minIntervalMs) return;
        THROTTLE.put(key, now);
        if (THROTTLE.size() > 128) THROTTLE.clear();
        log(c, level, tag, msg);
    }

    public static void log(Context c, String level, String tag, String msg) {
        try {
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
            if (f.length() > 2_000_000) {
                String all = readText(f);
                String tail = all.length() > 1_000_000
                        ? all.substring(all.length() - 1_000_000) : all;
                try (FileOutputStream os = new FileOutputStream(f, false)) {
                    os.write(tail.getBytes(StandardCharsets.UTF_8));
                }
            }
        } catch (Exception ignored) {}
    }

    /** Only a real engine/rate change moves Diagnostics "Last change". */
    public static void noteEngineChange(Context c, String pkg, int hz) {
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
        Prefs.diag(c).edit().remove("log").remove("err")
                .remove("last_theme_sig").remove("last_pull_ms").apply();
    }

    private static String readText(File f) throws Exception {
        try (FileInputStream is = new FileInputStream(f)) {
            long len = Math.min(f.length(), 4_000_000L);
            byte[] buf = new byte[(int) len];
            int off = 0;
            int n;
            while (off < buf.length && (n = is.read(buf, off, buf.length - off)) > 0) off += n;
            return new String(buf, 0, off, StandardCharsets.UTF_8);
        }
    }
}
