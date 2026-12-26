package com.rrs.dravion.wireless;

// MiraHz Fix191: original wireless-debugging rate writer.
// Written from the public ADB protocol description (24-byte message
// framing, STLS upgrade, shell_v2 service) and the public pairing
// parameters (TLS 1.3, SPAKE2 over edwards25519 with the fixed M/N
// points, HKDF-SHA256 + AES-128-GCM PeerInfo exchange). No code was
// copied from Shizuku, LADB or any other app.
//
// Why this exists: Android blocks direct peak/min refresh-rate
// writes from modern apps (Fix190). A paired wireless-debugging
// connection runs shell commands with shell identity, which can
// write those keys, exactly like Shizuku does. The user therefore
// gets two writer options: Shizuku, or Wireless debugging.
//
// INTERNET permission note: Android requires INTERNET even for
// loopback (127.0.0.1) sockets, so this feature cannot work
// without it. MiraHz only ever connects to 127.0.0.1 (this phone's
// own adbd); it has no server, no analytics and no other network
// use. mDNS discovery only reads the local wireless-debugging
// service advertisement to learn the port.

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.RemoteInput;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.nsd.NsdManager;
import android.net.nsd.NsdServiceInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.text.InputType;
import android.util.Base64;
import android.util.Log;
import android.view.View;
import android.view.Gravity;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.rrs.dravion.ui.DravionEngine;
import com.rrs.dravion.ui.DravionEventLog;
import com.rrs.dravion.ui.DravionAccent;
import com.rrs.dravion.ui.DravionUi;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.math.BigInteger;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import java.security.KeyFactory;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.MessageDigest;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.SecureRandom;
import java.security.Signature;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.interfaces.RSAPrivateKey;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.PKCS8EncodedKeySpec;
import java.security.spec.X509EncodedKeySpec;
import java.util.Arrays;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

import javax.crypto.Cipher;
import javax.crypto.Mac;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import javax.net.ssl.KeyManager;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLParameters;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509KeyManager;
import javax.net.ssl.X509TrustManager;

import java.security.Principal;

public final class DravionWireless {
    private static final String TAG = "DravionWireless";
    public static final int NOT_HANDLED = -999;

    private static final String PREF_PAIRED = "dr_wireless_paired";
    private static final String PREF_PORT = "dr_wireless_port";
    private static final String PREF_LAST_OK = "dr_wireless_last_ok";
    private static final String PREF_LAST_ERR = "dr_wireless_last_err";

    private static final int A_CNXN = 0x4e584e43;
    private static final int A_AUTH = 0x48545541;
    private static final int A_OPEN = 0x4e45504f;
    private static final int A_OKAY = 0x59414b4f;
    private static final int A_CLSE = 0x45534c43;
    private static final int A_WRTE = 0x45545257;
    private static final int A_STLS = 0x534c5453;
    private static final int AUTH_TOKEN = 1;
    private static final int AUTH_SIGNATURE = 2;
    private static final int AUTH_RSAPUBLICKEY = 3;

    private static final Object LOCK = new Object();
    private static Socket socket;
    private static InputStream in;
    private static OutputStream out;
    private static int nextLocalId = 1;
    private static String lastError = "";
    // Fix198: persistent connection. Once connected over loopback the
    // socket must survive Wi-Fi off (127.0.0.1 needs no Wi-Fi); the
    // old code cleared the cached port on any failure, forcing mDNS
    // rediscovery which cannot work with Wi-Fi off, and had no
    // keepalive so an idle/dead socket was only found on next write.
    private static int connectedPort = 0;
    private static long lastActivityMs = 0;
    private static Thread keepAliveThread;
    private static long lastGuideNotifyMs = 0;
    // Fix199: auto re-enable. WRITE_SECURE_SETTINGS is a development
    // permission already declared in the manifest; once the wireless
    // shell grants it to MiraHz (pm grant), the grant persists across
    // reboot/update and MiraHz can write Settings.Global
    // adb_wifi_enabled/adb_enabled itself to try to turn Wireless
    // debugging back on after Android turns it off. AdbService may
    // still require Wi-Fi for the actual first start; that limit is
    // logged and shown honestly, never promised away.
    private static boolean secureGrantDone = false;
    private static long lastAutoEnableLoopMs = 0;
    // Fix200: phone log 2026-12-26 showed two bare "Wireless
    // debugging not found" failures 6s apart (mDNS timeout) with
    // no grant/auto-enable lines at all. Root cause: the grant
    // only happened at the end of a successful openConnection,
    // which had never succeeded on that phone (cached port still
    // 0), so writeAutoEnableKeys silently returned false and the
    // retry loop (which also required a known port) never ran.
    // Fix200 logs the full state on every connect, can take the
    // one-time grant through an already-authorized Shizuku shell,
    // runs auto-enable rounds with mDNS rediscovery even with no
    // cached port, and gives a clear one-time guide otherwise.
    private static long lastShizukuGrantTryMs = 0;
    private static boolean forceAutoEnableNext = false;
    // Fix202: ANR audit. LOCK is held for a whole connect (grant
    // wait, mDNS, auto-enable sleeps, socket timeouts: tens of
    // seconds), so nothing on the main thread may wait for it.
    // statusText used to synchronize(LOCK) and refreshSettings /
    // showDialog run on the UI thread: Settings open or dialog
    // dismiss during a background connect could freeze input for
    // 5s+ (phone ANR 2026-12-26, install load made it worse).
    // UI now reads these volatile flags only, and every blocking
    // entry point (pair / test / runCommands / capture / forget /
    // log) refuses or queues off the main thread.
    private static volatile boolean connectedFlag = false;
    private static volatile int pairedCache = -1;
    // Fix203: phone log 2026-12-26: paired=true grant=true
    // adb_wifi_enabled=1, yet adbd refused every loopback connect
    // with Wi-Fi off (ColorOS AdbService does not listen without a
    // Wi-Fi network, so writing the Global keys alone cannot start
    // it), and keepalive/rate/overlay retries re-ran the full
    // rounds every few seconds, spamming Diagnostics. Two fixes:
    // (1) exponential reconnect backoff (30s doubling to 5min,
    // user-tapped Test / Start-without-Wi-Fi bypasses once), so a
    // dead adbd costs one quiet failure per window and rate writes
    // fall back to Modify/Shizuku immediately; (2) plain-ADB
    // loopback route: through an already-authorized Shizuku shell,
    // setprop service.adb.tcp.port 5555 + ctl.restart adbd makes
    // adbd listen on TCP 5555 regardless of Wi-Fi, and the existing
    // original plain-ADB client (legacy AUTH, same key) connects
    // to 127.0.0.1:5555. Honest limit: 5555 plain ADB is also
    // reachable from the local network while Wi-Fi is on, so this
    // only runs when the TLS wireless route is down, is throttled,
    // and is logged; Forget clears the property again.
    private static long lastConnectFailMs = 0;
    private static int connectFailStreak = 0;
    private static long lastPlainAdbTryMs = 0;
    // Fix205 plain-first state: last plain success (TLS rounds
    // skipped for 10min after it), last plain failure (15s
    // quiet window), quiet probe attempt log gate.
    private static long lastPlainOkMs = 0;
    private static long lastPlainFailMs = 0;
    private static boolean quietConnectLog = false;
    // Fix204 Chowkidar: plain 5555 is opt-in only (UI warning,
    // default off), Test/Start-without-Wi-Fi bypass its throttle,
    // 5555 never overwrites the TLS cached port, Forget reports
    // clear rc honestly, backoff failures log once per window.
    private static boolean forcePlainNext = false;
    private static long lastBackoffLogMs = 0;

    private DravionWireless() {}

    // ------------------------------------------------------------ state

    private static SharedPreferences prefs(Context ctx) {
        return ctx.getSharedPreferences("dravion_diag", Context.MODE_PRIVATE);
    }

    public static boolean isPaired(Context ctx) {
        if (ctx == null) return false;
        int cached = pairedCache;
        if (cached >= 0) return cached == 1;
        boolean paired;
        try {
            paired = prefs(ctx).getBoolean(PREF_PAIRED, false)
                    && keyFile(ctx).exists() && certFile(ctx).exists();
        } catch (Throwable t) {
            paired = false;
        }
        pairedCache = paired ? 1 : 0;
        return paired;
    }

    private static boolean isMainThread() {
        return Looper.myLooper() == Looper.getMainLooper();
    }

    public static boolean activityAlive(Activity activity) {
        return activity != null && !activity.isFinishing()
                && (Build.VERSION.SDK_INT < 17
                        || !activity.isDestroyed());
    }

    // Fix202: named background dispatcher (no anonymous classes, so
    // existing $N numbering is kept). Modes: 0 runCommands, 1 test,
    // 2 pair, 3 forget, 4 refreshSettings, 5 bindSettings,
    // 6 showDialog, 7 log. Modes 4-6 are posted to the main looper;
    // the rest run on a fresh background thread.
    private static final class BackgroundRunnable implements Runnable {
        private final int mode;
        private final Context ctx;
        private final String[] commands;
        private final String text;
        private final int port;
        private final View root;
        BackgroundRunnable(int mode, Context ctx, String[] commands,
                String text, int port, View root) {
            this.mode = mode; this.ctx = ctx; this.commands = commands;
            this.text = text; this.port = port; this.root = root;
        }
        public void run() {
            if (mode == 0) {
                runCommands(commands);
            } else if (mode == 1) {
                testConnection(ctx);
            } else if (mode == 2) {
                String error = pair(ctx, text, port);
                if (error == null) {
                    testConnection(ctx);
                    toast(ctx, "Wireless paired");
                } else {
                    toast(ctx, error);
                }
            } else if (mode == 3) {
                forget(ctx);
                if (ctx instanceof Activity) {
                    refreshSettings((Activity) ctx);
                }
            } else if (mode == 4) {
                refreshSettings((Activity) ctx);
            } else if (mode == 5) {
                bindSettings((Activity) ctx, root);
            } else if (mode == 6) {
                showDialog((Activity) ctx);
            } else if (mode == 7) {
                log(ctx, text);
            }
        }
    }

    private static void runInBackground(int mode, Context ctx,
            String[] commands, String text, int port) {
        new Thread(new BackgroundRunnable(mode, ctx, commands, text,
                port, null), "mirahz-wireless-bg").start();
    }

    /** Fix207: volatile flag only, no LOCK wait (ANR-safe). */
    public static boolean isConnected() { return connectedFlag; }

    public static boolean writerReady(Context ctx) {
        return isPaired(ctx);
    }

    public static String statusText(Context ctx) {
        if (!isPaired(ctx)) return "Not paired - tap to set up";
        long ok = 0;
        String err = "";
        try {
            ok = prefs(ctx).getLong(PREF_LAST_OK, 0);
            err = prefs(ctx).getString(PREF_LAST_ERR, "");
        } catch (Throwable ignored) {}
        // Fix202: never wait for LOCK on the UI thread; a connect
        // in progress holds it for tens of seconds.
        if (connectedFlag) {
            return "Paired - connected";
        }
        if (!hasSecureSettings(ctx)) {
            return "Paired - one-time setup needed: turn Wi-Fi and"
                    + " Wireless debugging on once, tap Test"
                    + " connection (or keep Shizuku running and"
                    + " authorized). After that MiraHz can turn"
                    + " Wireless debugging back on by itself";
        }
        if (ok > 0 && (err == null || err.length() == 0)) {
            return "Paired - auto re-enable armed, will reconnect"
                    + " when needed";
        }
        if (err != null && err.length() > 0) {
            return "Paired - last try failed: " + err;
        }
        return "Paired - auto re-enable armed, will reconnect"
                + " when needed";
    }

    private static void log(Context ctx, String msg) {
        Log.i(TAG, msg);
        if (isMainThread()) {
            // Event-log prefs write is synchronized; keep it off UI.
            runInBackground(7, ctx, null, msg, 0);
            return;
        }
        try {
            if (ctx != null) DravionEventLog.log(ctx, msg);
        } catch (Throwable ignored) {}
    }

    private static Context appCtx() {
        try {
            return DravionEngine.getApplicationContext();
        } catch (Throwable t) {
            return null;
        }
    }

    // ------------------------------------------------------------ key + cert

    private static File keyFile(Context ctx) {
        return new File(ctx.getFilesDir(), "wireless_adb_key.pkcs8");
    }

    private static File pubFile(Context ctx) {
        return new File(ctx.getFilesDir(), "wireless_adb_key.pub");
    }

    private static File certFile(Context ctx) {
        return new File(ctx.getFilesDir(), "wireless_adb_cert.der");
    }

    private static byte[] readAll(File f) throws IOException {
        FileInputStream fis = new FileInputStream(f);
        try {
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = fis.read(buf)) > 0) bos.write(buf, 0, n);
            return bos.toByteArray();
        } finally {
            fis.close();
        }
    }

    private static void writeAll(File f, byte[] data) throws IOException {
        FileOutputStream fos = new FileOutputStream(f);
        try {
            fos.write(data);
            fos.flush();
        } finally {
            fos.close();
        }
    }

    private static KeyPair loadOrCreateKey(Context ctx) throws Exception {
        File kf = keyFile(ctx);
        File pf = pubFile(ctx);
        File cf = certFile(ctx);
        if (kf.exists() && pf.exists() && cf.exists()) {
            KeyFactory rsa = KeyFactory.getInstance("RSA");
            PrivateKey priv = rsa.generatePrivate(new PKCS8EncodedKeySpec(readAll(kf)));
            PublicKey pub = rsa.generatePublic(new X509EncodedKeySpec(readAll(pf)));
            return new KeyPair(pub, priv);
        }
        KeyPairGenerator gen = KeyPairGenerator.getInstance("RSA");
        gen.initialize(2048, new SecureRandom());
        KeyPair kp = gen.generateKeyPair();
        byte[] cert = selfSignedCert(kp);
        writeAll(kf, kp.getPrivate().getEncoded());
        writeAll(pf, kp.getPublic().getEncoded());
        writeAll(cf, cert);
        log(ctx, "Wireless: new pairing key created");
        return kp;
    }

    // Minimal DER writer for a self-signed X.509 certificate.
    private static byte[] der(int tag, byte[] body) throws IOException {
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        bos.write(tag);
        writeLen(bos, body.length);
        bos.write(body);
        return bos.toByteArray();
    }

    private static void writeLen(ByteArrayOutputStream bos, int len) {
        if (len < 128) {
            bos.write(len);
        } else if (len < 256) {
            bos.write(0x81);
            bos.write(len);
        } else {
            bos.write(0x82);
            bos.write((len >> 8) & 0xff);
            bos.write(len & 0xff);
        }
    }

    private static byte[] concat(byte[]... parts) throws IOException {
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        for (byte[] p : parts) bos.write(p);
        return bos.toByteArray();
    }

    private static byte[] selfSignedCert(KeyPair kp) throws Exception {
        // sha256WithRSAEncryption OID 1.2.840.113549.1.1.11 + NULL params
        byte[] algId = der(0x30, concat(
                der(0x06, new byte[]{0x2a, (byte) 0x86, 0x48, (byte) 0x86,
                        (byte) 0xf7, 0x0d, 0x01, 0x01, 0x0b}),
                der(0x05, new byte[0])));
        // Name: CN=MiraHz
        byte[] cn = der(0x0c, "MiraHz".getBytes(StandardCharsets.UTF_8));
        byte[] atv = der(0x30, concat(
                der(0x06, new byte[]{0x55, 0x04, 0x03}), cn));
        byte[] name = der(0x30, der(0x31, atv));
        byte[] serial = der(0x02, new byte[]{0x01});
        byte[] version = der(0xa0, der(0x02, new byte[]{0x02}));
        // Validity 2024-01-01 .. 2049-01-01 (UTCTime)
        byte[] validity = der(0x30, concat(
                der(0x17, "240101000000Z".getBytes(StandardCharsets.US_ASCII)),
                der(0x17, "490101000000Z".getBytes(StandardCharsets.US_ASCII))));
        byte[] spki = kp.getPublic().getEncoded(); // already DER
        // Extensions [3]: BasicConstraints CA:false, KeyUsage
        // digitalSignature+keyEncipherment, ExtKeyUsage clientAuth.
        // Without KeyUsage/EKU some TLS stacks refuse to offer the
        // cert as a client certificate at all.
        byte[] bc = der(0x30, concat(
                der(0x06, new byte[]{0x55, 0x1d, 0x13}),
                der(0x01, new byte[]{(byte) 0xff}),
                der(0x04, der(0x30, new byte[0]))));
        byte[] ku = der(0x30, concat(
                der(0x06, new byte[]{0x55, 0x1d, 0x0f}),
                der(0x01, new byte[]{(byte) 0xff}),
                der(0x04, der(0x03, new byte[]{0x05, (byte) 0xa0}))));
        byte[] eku = der(0x30, concat(
                der(0x06, new byte[]{0x55, 0x1d, 0x25}),
                der(0x04, der(0x30, der(0x06,
                        new byte[]{0x2b, 0x06, 0x01, 0x05, 0x05, 0x07, 0x03, 0x02})))));
        byte[] extensions = der(0xa3, der(0x30, concat(bc, ku, eku)));
        byte[] tbs = der(0x30, concat(version, serial, algId, name, validity, name, spki,
                extensions));
        Signature sig = Signature.getInstance("SHA256withRSA");
        sig.initSign(kp.getPrivate());
        sig.update(tbs);
        byte[] sigBytes = sig.sign();
        byte[] bitString = der(0x03, concat(new byte[]{0}, sigBytes));
        return der(0x30, concat(tbs, algId, bitString));
    }


    private static final class ClientKeyManager implements X509KeyManager {
        private final Context ctx;
        private final KeyPair kp;
        private final X509Certificate cert;
        ClientKeyManager(Context ctx, KeyPair kp, X509Certificate cert) {
            this.ctx = ctx; this.kp = kp; this.cert = cert;
        }
        public String[] getClientAliases(String keyType, Principal[] issuers) {
            return new String[]{"adb"};
        }
        public String chooseClientAlias(String[] keyTypes,
                Principal[] issuers, Socket socket) {
            log(ctx, "Wireless TLS: presenting client certificate");
            return "adb";
        }
        public String[] getServerAliases(String keyType, Principal[] issuers) {
            return null;
        }
        public String chooseServerAlias(String keyType,
                Principal[] issuers, Socket socket) {
            return null;
        }
        public X509Certificate[] getCertificateChain(String alias) {
            return new X509Certificate[]{cert};
        }
        public PrivateKey getPrivateKey(String alias) {
            return kp.getPrivate();
        }
    }

    private static final class KeepAliveRunnable implements Runnable {
        private final Context app;
        KeepAliveRunnable(Context app) { this.app = app; }
        public void run() {
            while (true) {
                try { Thread.sleep(45000); }
                catch (InterruptedException e) { return; }
                if (!isPaired(app)) return;
                keepAliveTick(app);
            }
        }
    }

    private static final class DevSettingsClick
            implements View.OnClickListener {
        private final Context ctx;
        private final AlertDialog dialog;
        DevSettingsClick(Context ctx, AlertDialog dialog) {
            this.ctx = ctx; this.dialog = dialog;
        }
        public void onClick(View v) {
            pairingPendingUntil =
                    System.currentTimeMillis() + 3 * 60 * 1000;
            showPairingNotification(ctx,
                    "Turn on Wireless debugging, tap Pair "
                            + "device with pairing code, then "
                            + "type the code here.");
            log(ctx, "Wireless pairing: Open developer "
                    + "settings button, notification code "
                    + "entry armed");
            dialog.dismiss();
            openDeveloperSettings(ctx);
        }
    }

    // Fix199: optional "start without Wi-Fi" button. MiraHz never
    // turns Wi-Fi off itself; the user may turn it off, wait, and
    // MiraHz runs its auto re-enable loop (write adb_wifi_enabled=1,
    // wait for adbd, retry). If Android still will not start adbd
    // without Wi-Fi, the status says to turn Wi-Fi back on once.
    // Named class (not anonymous) so existing $N numbering is kept.
    private static final class WifiFreeClick
            implements View.OnClickListener, Runnable {
        private final Activity activity;
        private final TextView status;
        private int phase = 0;
        private String result = "";
        WifiFreeClick(Activity activity, TextView status) {
            this.activity = activity;
            this.status = status;
        }
        public void onClick(View v) {
            if (!isPaired(activity)) {
                status.setText("Pair once first (Start easy pairing). "
                        + "After that MiraHz can try to turn Wireless "
                        + "debugging back on by itself.");
                return;
            }
            if (!hasSecureSettings(activity)) {
                // Fix200: do not dead-end. testConnection now tries
                // the one-time grant through authorized Shizuku and
                // then the auto-enable rounds; if neither works the
                // result text is the clear one-time guide.
                status.setText("One-time setup first: MiraHz will"
                        + " try to get the auto re-enable permission"
                        + " through Shizuku (keep it running and"
                        + " authorized), or turn Wi-Fi and Wireless"
                        + " debugging on once and tap Test"
                        + " connection. Trying now, please wait");
                log(activity, "Wireless auto-enable: start-without-"
                        + "Wi-Fi tapped without grant, trying"
                        + " one-time grant flow");
                forceAutoEnableNext = true;
                forcePlainNext();
                phase = 0;
                new Thread(this, "mirahz-wireless-wififree").start();
                return;
            }
            status.setText("Optional: turn Wi-Fi off yourself "
                    + "(MiraHz never turns Wi-Fi off), wait about "
                    + "10 seconds. MiraHz keeps trying to turn "
                    + "Wireless debugging on by itself. Trying now, "
                    + "please wait");
            log(activity, "Wireless auto-enable: start-without-Wi-Fi"
                    + " tapped by user, running auto re-enable loop");
            forceAutoEnableNext = true;
            forcePlainNext();
            phase = 0;
            new Thread(this, "mirahz-wireless-wififree").start();
        }
        public void run() {
            if (phase == 0) {
                result = testConnection(activity);
                phase = 1;
                new Handler(Looper.getMainLooper()).post(this);
            } else {
                if (!activityAlive(activity)) return;
                status.setText(result + ". If Android did not start "
                        + "Wireless debugging without Wi-Fi, turn Wi-Fi "
                        + "back on once and MiraHz reconnects by "
                        + "itself, no pairing again.");
                refreshSettings(activity);
            }
        }
    }

    private static SSLContext sslContext(final Context ctx) throws Exception {
        final KeyPair kp = loadOrCreateKey(ctx);
        // Regenerate the cert from the same key every time (RSA
        // PKCS#1 v1.5 signing is deterministic, same bytes) so an
        // existing install picks up the KeyUsage/EKU extensions
        // added in Fix197 without changing the paired public key.
        byte[] certDer = selfSignedCert(kp);
        try { writeAll(certFile(ctx), certDer); } catch (Throwable ignored) {}
        CertificateFactory cf = CertificateFactory.getInstance("X.509");
        final X509Certificate cert = (X509Certificate) cf.generateCertificate(
                new java.io.ByteArrayInputStream(certDer));
        // Fix197: do NOT use the platform default KeyManager. It
        // filters client aliases by the acceptable-issuer list and
        // auth types in the server CertificateRequest; adbd's list
        // does not contain our self-signed issuer, so it offered
        // NO client certificate and adbd aborted the STLS connect
        // with TLSV1_ALERT_CERTIFICATE_REQUIRED (pairing worked
        // because pairing does not require the client cert). We
        // have exactly one identity, the paired key: always
        // present it, whatever issuers adbd asks for.
        KeyManager[] keyManagers = new KeyManager[]{
                new ClientKeyManager(ctx, kp, cert)};
        // adbd presents a self-signed cert; trust comes from pairing
        // (SPAKE2 code) and from adbd checking our key, not from CA
        // verification of the device cert. We only connect to
        // 127.0.0.1, this phone's own adbd.
        TrustManager[] trustAll = new TrustManager[]{new X509TrustManager() {
            public void checkClientTrusted(X509Certificate[] c, String a) {}
            public void checkServerTrusted(X509Certificate[] c, String a) {}
            public X509Certificate[] getAcceptedIssuers() {
                return new X509Certificate[0];
            }
        }};
        SSLContext sc = SSLContext.getInstance("TLS");
        sc.init(keyManagers, trustAll, new SecureRandom());
        return sc;
    }

    private static SSLSocket wrapTls(Context ctx, Socket plain, String host, int port)
            throws Exception {
        SSLSocket ssl = (SSLSocket) sslContext(ctx).getSocketFactory()
                .createSocket(plain, host, port, true);
        ssl.setEnabledProtocols(new String[]{"TLSv1.3"});
        try {
            SSLParameters params = ssl.getSSLParameters();
            params.setApplicationProtocols(new String[]{"adb"});
            ssl.setSSLParameters(params);
        } catch (Throwable t) {
            log(ctx, "Wireless TLS: ALPN set failed " + shortErr(t));
        }
        ssl.setSoTimeout(10000);
        ssl.startHandshake();
        try {
            log(ctx, "Wireless TLS: handshake ok protocol="
                    + ssl.getSession().getProtocol()
                    + " alpn=" + ssl.getApplicationProtocol());
        } catch (Throwable ignored) {}
        return ssl;
    }

    // ADB public key wire format: 524-byte struct, base64, name, NUL.
    private static byte[] adbPublicKeyBytes(KeyPair kp) throws Exception {
        RSAPublicKey pub = (RSAPublicKey) kp.getPublic();
        BigInteger n = pub.getModulus();
        int words = 64;
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        writeLe32(bos, words);
        // n0inv = -n^-1 mod 2^32
        BigInteger two32 = BigInteger.ONE.shiftLeft(32);
        BigInteger nInv = n.mod(two32).modInverse(two32);
        long n0inv = two32.subtract(nInv).longValue() & 0xffffffffL;
        writeLe32(bos, (int) n0inv);
        writeLeWords(bos, n, words);
        BigInteger rr = BigInteger.ONE.shiftLeft(2 * 2048).mod(n);
        writeLeWords(bos, rr, words);
        writeLe32(bos, pub.getPublicExponent().intValue());
        String b64 = Base64.encodeToString(bos.toByteArray(), Base64.NO_WRAP);
        return (b64 + " mirahz@wireless\0").getBytes(StandardCharsets.US_ASCII);
    }

    private static void writeLe32(ByteArrayOutputStream bos, int v) {
        bos.write(v & 0xff);
        bos.write((v >> 8) & 0xff);
        bos.write((v >> 16) & 0xff);
        bos.write((v >> 24) & 0xff);
    }

    private static void writeLeWords(ByteArrayOutputStream bos, BigInteger v, int words) {
        byte[] be = v.toByteArray();
        int total = words * 4;
        for (int i = 0; i < total; i++) {
            int idx = be.length - 1 - i;
            bos.write(idx >= 0 ? be[idx] & 0xff : 0);
        }
    }

    // ------------------------------------------------------------ edwards25519

    private static final BigInteger P = BigInteger.ONE.shiftLeft(255)
            .subtract(BigInteger.valueOf(19));
    private static final BigInteger L = BigInteger.ONE.shiftLeft(252)
            .add(new BigInteger("27742317777372353535851937790883648493"));
    private static final BigInteger D = BigInteger.valueOf(-121665)
            .multiply(BigInteger.valueOf(121666).modInverse(P)).mod(P);
    private static final BigInteger SQRT_M1 = BigInteger.valueOf(2)
            .modPow(P.subtract(BigInteger.ONE).divide(BigInteger.valueOf(4)), P);

    private static final class Pt {
        final BigInteger x, y;
        Pt(BigInteger x, BigInteger y) { this.x = x; this.y = y; }
    }

    private static Pt basePoint() {
        BigInteger by = BigInteger.valueOf(4)
                .multiply(BigInteger.valueOf(5).modInverse(P)).mod(P);
        return new Pt(recoverX(by, false), by);
    }

    private static BigInteger recoverX(BigInteger y, boolean xOdd) {
        BigInteger y2 = y.multiply(y).mod(P);
        BigInteger xx = y2.subtract(BigInteger.ONE)
                .multiply(D.multiply(y2).add(BigInteger.ONE).modInverse(P)).mod(P);
        BigInteger x = xx.modPow(P.add(BigInteger.valueOf(3))
                .divide(BigInteger.valueOf(8)), P);
        if (!x.multiply(x).mod(P).equals(xx)) {
            x = x.multiply(SQRT_M1).mod(P);
        }
        if (!x.multiply(x).mod(P).equals(xx)) {
            throw new IllegalArgumentException("point not on curve");
        }
        if (x.testBit(0) != xOdd) x = P.subtract(x);
        return x;
    }

    private static Pt decodePoint(byte[] enc) {
        if (enc.length != 32) throw new IllegalArgumentException("bad point size");
        byte[] le = enc.clone();
        boolean xOdd = (le[31] & 0x80) != 0;
        le[31] &= 0x7f;
        BigInteger y = leToBig(le).mod(P);
        return new Pt(recoverX(y, xOdd), y);
    }

    private static byte[] encodePoint(Pt pt) {
        byte[] out = bigToLe(pt.y, 32);
        if (pt.x.testBit(0)) out[31] |= (byte) 0x80;
        return out;
    }

    private static Pt pointAdd(Pt a, Pt b) {
        BigInteger x1x2 = a.x.multiply(b.x).mod(P);
        BigInteger y1y2 = a.y.multiply(b.y).mod(P);
        BigInteger dxxyy = D.multiply(x1x2).multiply(y1y2).mod(P);
        BigInteger x3 = a.x.multiply(b.y).add(b.x.multiply(a.y)).mod(P)
                .multiply(BigInteger.ONE.add(dxxyy).modInverse(P)).mod(P);
        BigInteger y3 = y1y2.add(x1x2).mod(P)
                .multiply(BigInteger.ONE.subtract(dxxyy).mod(P).modInverse(P)).mod(P);
        return new Pt(x3, y3);
    }

    private static Pt pointNeg(Pt a) {
        return new Pt(P.subtract(a.x).mod(P), a.y);
    }

    private static Pt scalarMult(BigInteger scalar, Pt pt) {
        Pt result = new Pt(BigInteger.ZERO, BigInteger.ONE);
        Pt addend = pt;
        BigInteger s = scalar;
        while (s.signum() > 0) {
            if (s.testBit(0)) result = pointAdd(result, addend);
            addend = pointAdd(addend, addend);
            s = s.shiftRight(1);
        }
        return result;
    }

    private static BigInteger leToBig(byte[] le) {
        byte[] be = new byte[le.length];
        for (int i = 0; i < le.length; i++) be[i] = le[le.length - 1 - i];
        return new BigInteger(1, be);
    }

    private static byte[] bigToLe(BigInteger v, int len) {
        byte[] be = v.toByteArray();
        byte[] out = new byte[len];
        for (int i = 0; i < len; i++) {
            int idx = be.length - 1 - i;
            out[i] = idx >= 0 ? be[idx] : 0;
        }
        return out;
    }

    // Fixed SPAKE2 mask points for edwards25519 (public protocol
    // constants, generated from the well-known seed strings).
    private static final String POINT_M =
            "5ada7e4bf6ddd9adb6626d32131c6b5c51a1e347a3478f53cfcf441b88eed12e";
    private static final String POINT_N =
            "10e3df0ae37d8e7a99b5fe74b44672103dbddcbd06af680d71329a11693bc778";

    private static byte[] hex(String s) {
        byte[] out = new byte[s.length() / 2];
        for (int i = 0; i < out.length; i++) {
            out[i] = (byte) Integer.parseInt(s.substring(i * 2, i * 2 + 2), 16);
        }
        return out;
    }

    // ------------------------------------------------------------ pairing

    private static byte[] hkdfSha256(byte[] ikm, byte[] info, int len) throws Exception {
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(new SecretKeySpec(new byte[32], "HmacSHA256"));
        byte[] prk = mac.doFinal(ikm);
        ByteArrayOutputStream okm = new ByteArrayOutputStream();
        byte[] t = new byte[0];
        int counter = 1;
        while (okm.size() < len) {
            mac.init(new SecretKeySpec(prk, "HmacSHA256"));
            mac.update(t);
            mac.update(info);
            mac.update((byte) counter++);
            t = mac.doFinal();
            okm.write(t);
        }
        return Arrays.copyOf(okm.toByteArray(), len);
    }

    private static byte[] aesGcm(boolean encrypt, byte[] key, long counter, byte[] data)
            throws Exception {
        byte[] nonce = new byte[12];
        for (int i = 0; i < 8; i++) nonce[i] = (byte) ((counter >> (8 * i)) & 0xff);
        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        cipher.init(encrypt ? Cipher.ENCRYPT_MODE : Cipher.DECRYPT_MODE,
                new SecretKeySpec(key, "AES"), new GCMParameterSpec(128, nonce));
        return cipher.doFinal(data);
    }

    private static void writePairPacket(OutputStream o, int type, byte[] payload)
            throws IOException {
        o.write(1); // version
        o.write(type);
        o.write((payload.length >> 24) & 0xff);
        o.write((payload.length >> 16) & 0xff);
        o.write((payload.length >> 8) & 0xff);
        o.write(payload.length & 0xff);
        o.write(payload);
        o.flush();
    }

    private static byte[] readPairPacket(InputStream inp, int expectType) throws IOException {
        byte[] header = readFully(inp, 6);
        int version = header[0] & 0xff;
        int type = header[1] & 0xff;
        int len = ((header[2] & 0xff) << 24) | ((header[3] & 0xff) << 16)
                | ((header[4] & 0xff) << 8) | (header[5] & 0xff);
        if (version != 1) throw new IOException("pairing version " + version);
        if (type != expectType) throw new IOException("pairing packet type " + type);
        if (len < 0 || len > 16384) throw new IOException("pairing packet size " + len);
        return readFully(inp, len);
    }

    private static byte[] readFully(InputStream inp, int len) throws IOException {
        byte[] buf = new byte[len];
        int off = 0;
        while (off < len) {
            int n = inp.read(buf, off, len - off);
            if (n < 0) throw new IOException("connection closed");
            off += n;
        }
        return buf;
    }

    private static byte[] tlsExporter(Context ctx, SSLSocket ssl) throws Exception {
        // Fix195: org.conscrypt.Conscrypt is the bundled-library name
        // and does not exist on the platform (phone log: pairing died
        // right after the new key with that class name). The public
        // platform API is android.net.ssl.SSLSockets (API 29+); the
        // platform Conscrypt lives under com.android.org.conscrypt.
        // Try public first, then platform, then bundled. Label keeps
        // the trailing NUL exactly as the pairing protocol defines.
        String[] providers = new String[]{
                "android.net.ssl.SSLSockets",
                "com.android.org.conscrypt.Conscrypt",
                "org.conscrypt.Conscrypt"};
        StringBuilder failures = new StringBuilder();
        for (String provider : providers) {
            try {
                Class<?> cls = Class.forName(provider);
                java.lang.reflect.Method m = cls.getMethod(
                        "exportKeyingMaterial",
                        SSLSocket.class, String.class, byte[].class, int.class);
                Object result = m.invoke(null, ssl, "adb-label\u0000", null, 64);
                if (result instanceof byte[]
                        && ((byte[]) result).length == 64) {
                    log(ctx, "Wireless pairing: TLS exporter via " + provider);
                    return (byte[]) result;
                }
                failures.append(provider).append(" returned ")
                        .append(result == null ? "null"
                                : ((byte[]) result).length + " bytes")
                        .append("; ");
            } catch (Throwable t) {
                Throwable cause = t instanceof
                        java.lang.reflect.InvocationTargetException
                        && ((java.lang.reflect.InvocationTargetException) t)
                                .getCause() != null
                        ? ((java.lang.reflect.InvocationTargetException) t)
                                .getCause() : t;
                failures.append(provider).append(" failed ")
                        .append(cause.getClass().getName()).append(": ")
                        .append(cause.getMessage()).append("; ");
            }
        }
        throw new IOException("TLS exporter unavailable: " + failures);
    }

    /** Pair with this phone's adbd. Returns null on success, error text otherwise. */
    public static String pair(Context ctx, String code, int pairingPort) {
        if (isMainThread()) {
            log(ctx, "Wireless pairing: main-thread call queued"
                    + " in background (ANR guard)");
            runInBackground(2, ctx, null, code, pairingPort);
            return "Pairing in background, please wait";
        }
        try {
            if (code == null || code.trim().length() != 6) {
                return "Enter the 6-digit pairing code";
            }
            code = code.trim();
            int port = pairingPort;
            if (port <= 0) {
                log(ctx, "Wireless pairing: searching for pairing service");
                port = discoverPort(ctx, "_adb-tls-pairing._tcp", 12000);
                if (port <= 0) {
                    return "Pairing service not found. Keep the pairing code "
                            + "screen open, then try again";
                }
            }
            log(ctx, "Wireless pairing: connecting to 127.0.0.1:" + port);
            KeyPair kp = loadOrCreateKey(ctx);
            Socket plain = new Socket();
            plain.connect(new InetSocketAddress("127.0.0.1", port), 10000);
            SSLSocket ssl = wrapTls(ctx, plain, "127.0.0.1", port);
            try {
                byte[] exporter = tlsExporter(ctx, ssl);
                byte[] codeBytes = code.getBytes(StandardCharsets.UTF_8);
                byte[] password = concat(codeBytes, exporter);

                MessageDigest sha512 = MessageDigest.getInstance("SHA-512");
                byte[] passwordHash = sha512.digest(password);
                // BoringSSL sc_reduce reduces the full 64-byte SHA-512 hash
                // mod L; using only the first 32 bytes gave a different
                // mask scalar than adbd and AEADBadTag on PeerInfo.
                BigInteger w = leToBig(passwordHash).mod(L);
                // Clear the low 3 bits by adding multiples of L, so the
                // mask is in the prime-order subgroup.
                if (w.testBit(0)) w = w.add(L);
                if (w.testBit(1)) w = w.add(L.shiftLeft(1));
                if (w.testBit(2)) w = w.add(L.shiftLeft(2));

                SecureRandom random = new SecureRandom();
                byte[] privBytes = new byte[64];
                random.nextBytes(privBytes);
                BigInteger priv = leToBig(privBytes).mod(L).shiftLeft(3);

                Pt myPoint = pointAdd(scalarMult(priv, basePoint()),
                        scalarMult(w, decodePoint(hex(POINT_M))));
                byte[] myMsg = encodePoint(myPoint);

                OutputStream o = ssl.getOutputStream();
                InputStream inp = ssl.getInputStream();
                writePairPacket(o, 0, myMsg);
                byte[] theirMsg = readPairPacket(inp, 0);
                if (theirMsg.length != 32) {
                    return "Pairing failed: bad reply from phone";
                }
                Pt unblinded = pointAdd(decodePoint(theirMsg),
                        pointNeg(scalarMult(w, decodePoint(hex(POINT_N)))));
                Pt shared = scalarMult(priv, unblinded);
                byte[] sharedEnc = encodePoint(shared);

                ByteArrayOutputStream transcript = new ByteArrayOutputStream();
                byte[][] parts = new byte[][]{
                        "adb pair client\u0000".getBytes(StandardCharsets.UTF_8),
                        "adb pair server\u0000".getBytes(StandardCharsets.UTF_8),
                        myMsg, theirMsg, sharedEnc, passwordHash};
                for (byte[] part : parts) {
                    int n = part.length;
                    for (int i = 0; i < 8; i++) {
                        transcript.write(i < 4 ? ((n >> (8 * i)) & 0xff) : 0);
                    }
                    transcript.write(part);
                }
                byte[] spakeKey = sha512.digest(transcript.toByteArray());
                byte[] aesKey = hkdfSha256(spakeKey,
                        "adb pairing_auth aes-128-gcm key"
                                .getBytes(StandardCharsets.UTF_8), 16);

                byte[] peerInfo = new byte[8192];
                peerInfo[0] = 0; // ADB_RSA_PUB_KEY
                byte[] pub = adbPublicKeyBytes(kp);
                System.arraycopy(pub, 0, peerInfo, 1,
                        Math.min(pub.length, peerInfo.length - 1));
                byte[] encrypted = aesGcm(true, aesKey, 0, peerInfo);
                writePairPacket(o, 1, encrypted);
                byte[] reply = readPairPacket(inp, 1);
                byte[] plainReply;
                try {
                    plainReply = aesGcm(false, aesKey, 0, reply);
                } catch (Exception e) {
                    log(ctx, "Wireless pairing: code rejected (" + e + ")");
                    return "Wrong pairing code. Check the 6 digits and try again";
                }
                if (plainReply.length < 2 || plainReply[0] != 1) {
                    return "Pairing failed: unexpected reply from phone";
                }
                String guid = new String(plainReply, 1,
                        Math.min(64, plainReply.length - 1),
                        StandardCharsets.US_ASCII).trim();
                prefs(ctx).edit().putBoolean(PREF_PAIRED, true)
                        .putString(PREF_LAST_ERR, "").apply();
                pairedCache = 1;
                log(ctx, "Wireless pairing: success, device " + guid);
                return null;
            } finally {
                try { ssl.close(); } catch (Throwable ignored) {}
            }
        } catch (Throwable t) {
            String msg = "Pairing failed: " + shortErr(t);
            log(ctx, "Wireless pairing: " + msg);
            return msg;
        }
    }

    private static String shortErr(Throwable t) {
        // Exact step for Diagnostics: class + message + cause chain,
        // never just the message (a ClassNotFound message alone reads
        // as a bare class name and hides what actually failed).
        StringBuilder sb = new StringBuilder();
        Throwable cur = t;
        while (cur != null) {
            if (sb.length() > 0) sb.append(" caused by ");
            sb.append(cur.getClass().getName());
            if (cur.getMessage() != null && cur.getMessage().length() > 0) {
                sb.append(": ").append(cur.getMessage());
            }
            cur = cur.getCause() == cur ? null : cur.getCause();
        }
        String m = sb.toString();
        if (m.length() > 400) m = m.substring(0, 400);
        return m;
    }

    // ------------------------------------------------------------ discovery

    private static int discoverPort(Context ctx, final String serviceType, int timeoutMs) {
        final NsdManager nsd = (NsdManager) ctx.getSystemService(Context.NSD_SERVICE);
        if (nsd == null) return -1;
        final CountDownLatch latch = new CountDownLatch(1);
        final int[] foundPort = new int[]{-1};
        WifiManager.MulticastLock lock = null;
        try {
            WifiManager wifi = (WifiManager) ctx.getApplicationContext()
                    .getSystemService(Context.WIFI_SERVICE);
            if (wifi != null) {
                lock = wifi.createMulticastLock("mirahz-wireless");
                lock.setReferenceCounted(false);
                lock.acquire();
            }
        } catch (Throwable ignored) {}
        final NsdManager.DiscoveryListener listener = new NsdManager.DiscoveryListener() {
            public void onDiscoveryStarted(String type) {}
            public void onDiscoveryStopped(String type) {}
            public void onStartDiscoveryFailed(String type, int error) {
                latch.countDown();
            }
            public void onStopDiscoveryFailed(String type, int error) {}
            public void onServiceLost(NsdServiceInfo info) {}
            public void onServiceFound(NsdServiceInfo info) {
                try {
                    nsd.resolveService(info, new NsdManager.ResolveListener() {
                        public void onResolveFailed(NsdServiceInfo i, int error) {}
                        public void onServiceResolved(NsdServiceInfo i) {
                            if (i.getPort() > 0) {
                                foundPort[0] = i.getPort();
                                latch.countDown();
                            }
                        }
                    });
                } catch (Throwable ignored) {}
            }
        };
        try {
            nsd.discoverServices(serviceType, NsdManager.PROTOCOL_DNS_SD, listener);
            awaitLatch(latch, timeoutMs);
        } catch (Throwable t) {
            log(ctx, "Wireless discovery failed: " + shortErr(t));
        } finally {
            try { nsd.stopServiceDiscovery(listener); } catch (Throwable ignored) {}
            try { if (lock != null && lock.isHeld()) lock.release(); }
            catch (Throwable ignored) {}
        }
        return foundPort[0];
    }

    private static void awaitLatch(CountDownLatch latch, int timeoutMs)
            throws InterruptedException {
        latch.await((long) timeoutMs, TimeUnit.MILLISECONDS);
    }

    // ------------------------------------------------------------ ADB connection

    private static final class Msg {
        int command, arg0, arg1;
        byte[] data = new byte[0];
    }

    private static void writeMsg(OutputStream o, int command, int arg0, int arg1,
                                 byte[] data) throws IOException {
        int len = data == null ? 0 : data.length;
        int checksum = 0;
        if (data != null) for (byte b : data) checksum += b & 0xff;
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        writeLe32(bos, command);
        writeLe32(bos, arg0);
        writeLe32(bos, arg1);
        writeLe32(bos, len);
        writeLe32(bos, checksum);
        writeLe32(bos, command ^ 0xffffffff);
        if (data != null) bos.write(data);
        o.write(bos.toByteArray());
        o.flush();
    }

    private static int le32(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8)
                | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }

    private static Msg readMsg(InputStream inp) throws IOException {
        byte[] header = readFully(inp, 24);
        Msg m = new Msg();
        m.command = le32(header, 0);
        m.arg0 = le32(header, 4);
        m.arg1 = le32(header, 8);
        int len = le32(header, 12);
        int magic = le32(header, 20);
        if (magic != (m.command ^ 0xffffffff)) {
            throw new IOException("bad ADB header");
        }
        if (len < 0 || len > 1024 * 1024) throw new IOException("bad ADB size " + len);
        m.data = len > 0 ? readFully(inp, len) : new byte[0];
        return m;
    }

    private static void closeLocked() {
        connectedFlag = false;
        try { if (socket != null) socket.close(); } catch (Throwable ignored) {}
        socket = null;
        in = null;
        out = null;
        connectedPort = 0;
    }

    // Fix198: keepalive + reconnect. Runs only while paired. Pings
    // the existing loopback socket when idle; on failure reconnects
    // to the cached port first (no Wi-Fi/mDNS needed), then mDNS,
    // then cached again. If Android itself turned Wireless debugging
    // off (adbd gone), no app can restart it: notify a guide to
    // Developer options, at most once an hour.
    private static void startKeepAlive(final Context ctx) {
        synchronized (LOCK) {
            if (keepAliveThread != null && keepAliveThread.isAlive()) return;
            final Context app = ctx.getApplicationContext();
            keepAliveThread = new Thread(new KeepAliveRunnable(app),
                    "mirahz-wireless-keepalive");
            keepAliveThread.setDaemon(true);
            keepAliveThread.start();
            log(ctx, "Wireless keepalive: persistent connection guard on");
        }
    }


    private static boolean isIdle() {
        return System.currentTimeMillis() - lastActivityMs > 40000;
    }

    // Fix206: echo token in stdout is proof of life. rc=-1 only
    // means the shell_v2 exit frame was not parsed (plain 5555
    // screenshot 2026-12-26: ping "failed rc=-1" then plain
    // reconnect succeeded same second - socket was alive).
    // Retry once on an inconclusive reply; exceptions propagate
    // so only a real loss reaches the "connection lost" log.
    private static boolean keepAlivePingLocked206(Context app)
            throws Exception {
        for (int attempt = 0; attempt < 2; attempt++) {
            ShellResult r = shellLocked(app,
                    "echo mirahz-keepalive");
            if (r.stdout.contains("mirahz-keepalive")) return true;
        }
        return false;
    }

    private static void keepAliveTick(Context app) {
        synchronized (LOCK) {
            try {
                if (socket == null || socket.isClosed()) {
                    connectLocked(app);
                    log(app, "Wireless keepalive: reconnected"
                            + " (plain-first if opted in, no Wi-Fi"
                            + " needed)");
                } else if (isIdle()) {
                    if (!keepAlivePingLocked206(app)) {
                        throw new IOException(
                                "keepalive ping failed after"
                                + " retry rc=-1");
                    }
                }
            } catch (Throwable t) {
                closeLocked();
                if (shouldLogFailure(shortErr(t))) {
                    log(app, "Wireless keepalive: connection"
                            + " lost (" + shortErr(t)
                            + "), reconnecting (plain 5555 first"
                            + " if opted in)");
                }
                try {
                    connectLocked(app);
                    log(app, "Wireless keepalive:"
                            + " reconnected after loss");
                } catch (Throwable t2) {
                    if (shouldLogFailure(shortErr(t2))) {
                        log(app, "Wireless keepalive:"
                                + " reconnect failed ("
                                + shortErr(t2) + ")");
                    }
                    notifyAdbdOffGuide(app);
                }
            }
        }
    }

    private static void notifyAdbdOffGuide(Context ctx) {
        long now = System.currentTimeMillis();
        if (now - lastGuideNotifyMs < 3600000) return;
        lastGuideNotifyMs = now;
        try {
            NotificationManager nm = notifManager(ctx);
            if (nm == null) return;
            Intent intent = new Intent(
                    Settings.ACTION_APPLICATION_DEVELOPMENT_SETTINGS);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            PendingIntent pending = PendingIntent.getActivity(ctx, 198,
                    intent, PendingIntent.FLAG_UPDATE_CURRENT
                            | PendingIntent.FLAG_IMMUTABLE);
            String text = "Wireless debugging is off and MiraHz auto"
                    + " re-enable did not start it. Android may need"
                    + " Wi-Fi on for the first start. Tap to open"
                    + " Developer options and turn Wireless debugging on;"
                    + " MiraHz reconnects by itself, no pairing needed.";
            Notification notification = new Notification.Builder(ctx, CHANNEL)
                    .setSmallIcon(android.R.drawable.stat_sys_data_bluetooth)
                    .setContentTitle("MiraHz wireless")
                    .setContentText(text)
                    .setStyle(new Notification.BigTextStyle().bigText(text))
                    .setContentIntent(pending)
                    .setAutoCancel(true)
                    .build();
            nm.notify(NOTIF_ID + 1, notification);
            log(ctx, "Wireless keepalive: adbd off, guide notification shown");
        } catch (Throwable t) {
            Log.w(TAG, "guide notification failed", t);
        }
    }

    private static byte[] signToken(KeyPair kp, byte[] token) throws Exception {
        // ADB legacy auth: RSA private-encrypt the SHA-1 DigestInfo
        // prefix followed by the 20-byte token, PKCS#1 v1.5 padding.
        byte[] prefix = new byte[]{0x30, 0x21, 0x30, 0x09, 0x06, 0x05, 0x2b,
                0x0e, 0x03, 0x02, 0x1a, 0x05, 0x00, 0x04, 0x14};
        int keyLen = 256;
        byte[] em = new byte[keyLen];
        em[0] = 0;
        em[1] = 1;
        int psLen = keyLen - prefix.length - token.length - 3;
        Arrays.fill(em, 2, 2 + psLen, (byte) 0xff);
        em[2 + psLen] = 0;
        System.arraycopy(prefix, 0, em, 3 + psLen, prefix.length);
        System.arraycopy(token, 0, em, 3 + psLen + prefix.length, token.length);
        Cipher cipher = Cipher.getInstance("RSA/ECB/NoPadding");
        cipher.init(Cipher.ENCRYPT_MODE, kp.getPrivate());
        return cipher.doFinal(em);
    }

    private static boolean hasSecureSettings(Context ctx) {
        try {
            return ctx.checkSelfPermission(
                    "android.permission.WRITE_SECURE_SETTINGS")
                    == android.content.pm.PackageManager
                            .PERMISSION_GRANTED;
        } catch (Throwable t) {
            return false;
        }
    }

    private static void sleepQuiet(long ms) {
        try {
            Thread.sleep(ms);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            // Keep ms long-typed on both paths: reusing its register
            // for the Thread ref merges long/ref at the join and
            // ART's verifier rejects the class (checker rule).
            ms = 0;
        }
        if (ms == Long.MIN_VALUE) Log.i(TAG, "sleep");
    }

    private static int globalInt(Context ctx, String key) {
        try {
            return Settings.Global.getInt(ctx.getContentResolver(),
                    key, -1);
        } catch (Throwable t) {
            return -1;
        }
    }

    // Fix200: one-time grant through an already-authorized Shizuku
    // shell, for phones where a wireless connect has never yet
    // succeeded (so the Fix199 grant-on-connect never ran). Uses
    // reflection on the Shizuku API already bundled for the Shizuku
    // writer; never calls ShizukuShell.captureShizukuOnly, which
    // routes back into Wireless capture when Wireless is the chosen
    // writer and would recurse. Throttled, fully logged, never
    // throws. Returns true only if the grant is held afterwards.
    private static boolean tryGrantViaShizuku(Context ctx) {
        if (hasSecureSettings(ctx)) return true;
        long now = System.currentTimeMillis();
        if (now - lastShizukuGrantTryMs < 60000) {
            log(ctx, "Wireless auto-enable: Shizuku grant try"
                    + " throttled (ran under 60s ago)");
            return false;
        }
        lastShizukuGrantTryMs = now;
        try {
            Class<?> access = Class.forName(
                    "com.rrs.dravion.shizuku.ShizukuAccess");
            Object perm = access.getMethod("hasPermission")
                    .invoke(null);
            if (!Boolean.TRUE.equals(perm)) {
                log(ctx, "Wireless auto-enable: Shizuku not"
                        + " authorized, one-time grant unavailable"
                        + " through Shizuku");
                return false;
            }
            Class<?> shizuku = Class.forName("rikka.shizuku.Shizuku");
            String command = "pm grant com.rrs.dravion"
                    + " android.permission.WRITE_SECURE_SETTINGS";
            Object proc = shizuku.getMethod("newProcess",
                    String[].class, String[].class, String.class)
                    .invoke(null, new String[]{"sh", "-c", command},
                            null, null);
            boolean done = Boolean.TRUE.equals(proc.getClass()
                    .getMethod("waitForTimeout", long.class,
                            TimeUnit.class)
                    .invoke(proc, 8000L, TimeUnit.MILLISECONDS));
            int rc = done ? ((Integer) proc.getClass()
                    .getMethod("exitValue").invoke(proc)).intValue()
                    : -2;
            try {
                proc.getClass().getMethod("destroy").invoke(proc);
            } catch (Throwable ignored) {}
            boolean granted = hasSecureSettings(ctx);
            secureGrantDone = granted;
            log(ctx, "Wireless auto-enable: pm grant via Shizuku"
                    + " WRITE_SECURE_SETTINGS rc=" + rc
                    + " granted=" + granted
                    + (granted ? ", auto re-enable armed"
                            : ", will retry on next connect"));
            return granted;
        } catch (Throwable t) {
            log(ctx, "Wireless auto-enable: Shizuku grant failed ("
                    + shortErr(t) + "), will retry on next connect");
            return false;
        }
    }

    // Fix199: write the Global keys that ask Android to start
    // Wireless debugging. Only when WRITE_SECURE_SETTINGS is held.
    // Returns true if the write was attempted. AdbService may still
    // require Wi-Fi before adbd actually starts; the caller waits
    // and retries, and logs say so honestly.
    private static boolean writeAutoEnableKeys(Context ctx, int round) {
        if (!hasSecureSettings(ctx)) {
            if (round > 1) return false; // Fix205 quiet rounds
            log(ctx, "Wireless auto-enable: unavailable round "
                    + round + ", WRITE_SECURE_SETTINGS not granted"
                    + " yet - one-time connect needed (Wi-Fi and"
                    + " Wireless debugging on once, Test connection,"
                    + " or authorized Shizuku running)");
            return false;
        }
        try {
            android.content.ContentResolver resolver =
                    ctx.getContentResolver();
            // Fix200: on later rounds toggle 0 -> 1. If the key is
            // stale at 1 while adbd is dead, rewriting 1 may not
            // re-trigger AdbService; a real transition does.
            if (round > 1) {
                Settings.Global.putInt(resolver,
                        "adb_wifi_enabled", 0);
                sleepQuiet(700);
            }
            boolean wifi = Settings.Global.putInt(resolver,
                    "adb_wifi_enabled", 1);
            boolean adb = Settings.Global.putInt(resolver,
                    "adb_enabled", 1);
            boolean dev = Settings.Global.putInt(resolver,
                    "development_settings_enabled", 1);
            int readback = Settings.Global.getInt(resolver,
                    "adb_wifi_enabled", -1);
            if (round <= 1) log(ctx,
                    "Wireless auto-enable: round " + round
                    + " wrote adb_wifi_enabled=1 (" + wifi + ")"
                    + " adb_enabled=1 (" + adb + ")"
                    + " development_settings_enabled=1 (" + dev + ")"
                    + " readback adb_wifi_enabled=" + readback
                    + "; waiting for adbd (Wi-Fi may still be"
                    + " needed for first start)");
            return true;
        } catch (Throwable t) {
            log(ctx, "Wireless auto-enable: write failed round "
                    + round + " (" + shortErr(t) + ")");
            return false;
        }
    }

    // Fix199: after a successful connect, ask the wireless shell to
    // grant MiraHz WRITE_SECURE_SETTINGS (development permission,
    // already in the manifest; grant persists reboot/update), and
    // make sure the Global keys are 1. Settings puts are conditional
    // on the current value so a live adbd is not restarted under the
    // socket we just opened. Caller holds LOCK; shellLocked takes
    // no lock itself and this never calls connectLocked, so there is
    // no recursion/deadlock. Never throws: a grant failure must not
    // kill a working connection; it retries on the next connect
    // (secureGrantDone stays false). Once granted, once per process.
    private static void grantSecureSettingsLocked(Context ctx) {
        try {
            if (secureGrantDone) return;
            if (hasSecureSettings(ctx)) {
                secureGrantDone = true;
                log(ctx, "Wireless auto-enable:"
                        + " WRITE_SECURE_SETTINGS already granted,"
                        + " auto re-enable armed");
                return;
            }
            String command = "pm grant com.rrs.dravion"
                    + " android.permission.WRITE_SECURE_SETTINGS"
                    + "; [ \"$(settings get global"
                    + " adb_wifi_enabled)\" = \"1\" ]"
                    + " || settings put global adb_wifi_enabled 1"
                    + "; [ \"$(settings get global"
                    + " adb_enabled)\" = \"1\" ]"
                    + " || settings put global adb_enabled 1";
            ShellResult r = shellLocked(ctx, command);
            boolean granted = hasSecureSettings(ctx);
            secureGrantDone = granted;
            log(ctx, "Wireless auto-enable: pm grant"
                    + " WRITE_SECURE_SETTINGS rc=" + r.rc
                    + " granted=" + granted
                    + (r.stderr != null && r.stderr.trim().length() > 0
                            ? " err=" + r.stderr.trim() : "")
                    + (granted ? ", auto re-enable armed"
                            : ", will retry on next connect"));
        } catch (Throwable t) {
            // Shell stream may be desynced after a timeout; drop the
            // socket so the normal retry/keepalive path reconnects
            // cleanly instead of reading stale frames.
            closeLocked();
            log(ctx, "Wireless auto-enable: grant failed ("
                    + shortErr(t) + "), connection closed,"
                    + " will retry on next connect");
        }
    }

    // Throttle for the auto-enable rounds; user-tapped Test /
    // Start-without-Wi-Fi forces one run. Kept out of connectLocked
    // so no long register merges with refs at the round-loop join.
    private static boolean autoEnableLoopDue() {
        boolean forced = forceAutoEnableNext;
        forceAutoEnableNext = false;
        long now = System.currentTimeMillis();
        if (forced || now - lastAutoEnableLoopMs >= 30000) {
            lastAutoEnableLoopMs = now;
            return true;
        }
        return false;
    }

    // Fix203: run one fixed command through an already-authorized
    // Shizuku shell (reflection, same route as the Fix200 grant).
    // Returns exit code, or -99 when Shizuku is unavailable. Never
    // throws, never recurses into Wireless capture.
    private static int runViaShizuku(Context ctx, String command) {
        try {
            Class<?> access = Class.forName(
                    "com.rrs.dravion.shizuku.ShizukuAccess");
            Object perm = access.getMethod("hasPermission")
                    .invoke(null);
            if (!Boolean.TRUE.equals(perm)) return -99;
            Class<?> shizuku = Class.forName("rikka.shizuku.Shizuku");
            Object proc = shizuku.getMethod("newProcess",
                    String[].class, String[].class, String.class)
                    .invoke(null, new String[]{"sh", "-c", command},
                            null, null);
            boolean done = Boolean.TRUE.equals(proc.getClass()
                    .getMethod("waitForTimeout", long.class,
                            TimeUnit.class)
                    .invoke(proc, 8000L, TimeUnit.MILLISECONDS));
            int rc = done ? ((Integer) proc.getClass()
                    .getMethod("exitValue").invoke(proc)).intValue()
                    : -2;
            try {
                proc.getClass().getMethod("destroy").invoke(proc);
            } catch (Throwable ignored) {}
            return rc;
        } catch (Throwable t) {
            log(ctx, "Wireless plain-ADB: Shizuku shell unavailable ("
                    + shortErr(t) + ")");
            return -99;
        }
    }

    // Fix203: plain-ADB loopback route for Wi-Fi-off phones where
    // AdbService never listens (ColorOS log 2026-12-26). Ask the
    // authorized Shizuku shell to put adbd on TCP 5555 and restart
    // it, then connect with the original plain-ADB client. Only
    // when TLS wireless is down; throttled to once per 5 minutes;
    // every step logged. Returns true when connected.
    public static boolean plainAdbOptIn(Context ctx) {
        // Fix206: default ON (user order); explicit opt-out or
        // Forget stores false and still wins.
        return prefs(ctx).getBoolean(
                "dr_wireless_plain5555_optin", true);
    }
    public static boolean togglePlainAdbOptIn(Context ctx) {
        boolean now = !plainAdbOptIn(ctx);
        prefs(ctx).edit().putBoolean(
                "dr_wireless_plain5555_optin", now).apply();
        log(ctx, now ? "Wireless plain-ADB: user opted IN to plain"
                + " ADB 5555 without Wi-Fi (warning shown: reachable"
                + " on local network while Wi-Fi is on; Forget"
                + " clears it)"
                : "Wireless plain-ADB: user opted OUT of plain ADB"
                + " 5555; MiraHz will not start it");
        if (!now) { lastPlainOkMs = 0; lastPlainFailMs = 0; }
        return now;
    }
    public static void forcePlainNext() { forcePlainNext = true; }
    private static boolean shouldLogFailure(String err) {
        if (err == null || !err.contains("backing off")) return true;
        if (lastBackoffLogMs == lastConnectFailMs) return false;
        lastBackoffLogMs = lastConnectFailMs;
        return true;
    }
    private static final class PlainOptInClick
            implements View.OnClickListener {
        private final Context ctx;
        private final TextView status;
        private final Button button;
        PlainOptInClick(Context ctx, TextView status, Button button) {
            this.ctx = ctx; this.status = status;
            this.button = button;
        }
        public void onClick(View v) {
            boolean on = togglePlainAdbOptIn(ctx);
            button.setText(on ? "Plain ADB 5555 without Wi-Fi: ON"
                    + " (tap to turn off)"
                    : "Allow plain ADB 5555 without Wi-Fi: OFF");
            status.setText(on ? "Plain ADB 5555 is ON by your"
                    + " choice. Warning: while Wi-Fi is on, other"
                    + " devices on the same local network could reach"
                    + " port 5555. Tap Test connection or Start"
                    + " without Wi-Fi to use it. Forget pairing tries"
                    + " to clear it."
                    : "Plain ADB 5555 is OFF. MiraHz will not start"
                    + " it. If it was already open, Forget pairing"
                    + " tries to clear it (result in Diagnostics).");
        }
    }
    private static boolean plainRecentlyOk205(Context ctx) {
        return plainAdbOptIn(ctx) && lastPlainOkMs > 0
                && System.currentTimeMillis() - lastPlainOkMs
                        < 600000;
    }

    // Fix205 plain-first: direct 127.0.0.1:5555 connect first
    // (no setprop/adbd restart while it already listens); the
    // Shizuku setprop restart runs only after a direct failure,
    // throttled to once per 60s, user Test/Start-without-Wi-Fi
    // (forcePlainNext) bypasses both throttles. A plain failure
    // is quiet for 15s so rate writes/keepalive do not spam
    // sockets or logs, then plain is tried first again.
    private static boolean tryPlainAdb5555(Context ctx) {
        if (!plainAdbOptIn(ctx)) return false;
        long now = System.currentTimeMillis();
        boolean forced = forcePlainNext;
        forcePlainNext = false;
        if (!forced && now - lastPlainFailMs < 15000) return false;
        quietConnectLog = true;
        try {
            openConnection(ctx, 5555);
            quietConnectLog = false;
            lastPlainOkMs = System.currentTimeMillis();
            lastPlainFailMs = 0;
            log(ctx, "Wireless plain-first: connected"
                    + " 127.0.0.1:5555 without Wi-Fi"
                    + " (no TLS rounds)");
            return true;
        } catch (Exception directFail) {
            quietConnectLog = false;
            closeLocked();
        }
        if (!forced && now - lastPlainAdbTryMs < 60000) {
            lastPlainFailMs = System.currentTimeMillis();
            return false;
        }
        lastPlainAdbTryMs = now;
        int rc = runViaShizuku(ctx,
                "setprop service.adb.tcp.port 5555"
                + "; setprop ctl.restart adbd");
        if (rc == -99) {
            log(ctx, "Wireless plain-ADB: Shizuku not authorized,"
                    + " cannot start adbd on 5555 without Wi-Fi"
                    + " (plain-first direct connect also failed)");
            lastPlainFailMs = System.currentTimeMillis();
            return false;
        }
        log(ctx, "Wireless plain-ADB: setprop service.adb.tcp.port"
                + " 5555 + ctl.restart adbd via Shizuku rc=" + rc
                + " (plain ADB on 5555 is reachable on local"
                + " network while Wi-Fi is on; Forget clears it)");
        sleepQuiet(2000);
        quietConnectLog = true;
        try {
            openConnection(ctx, 5555);
            quietConnectLog = false;
            lastPlainOkMs = System.currentTimeMillis();
            lastPlainFailMs = 0;
            log(ctx, "Wireless plain-first: connected"
                    + " 127.0.0.1:5555 without Wi-Fi"
                    + " (no TLS rounds)");
            return true;
        } catch (Exception e) {
            quietConnectLog = false;
            closeLocked();
            log(ctx, "Wireless plain-ADB: 127.0.0.1:5555 connect"
                    + " failed (" + shortErr(e) + ")");
            lastPlainFailMs = System.currentTimeMillis();
            return false;
        }
    }

    // Fix203: reconnect backoff. After a failed connect, further
    // attempts inside the window fail fast and quietly (no rounds,
    // no log spam); rate writes then fall back to Modify/Shizuku
    // at once. Window: 30s doubling per streak, capped 5min.
    // A user-tapped Test / Start-without-Wi-Fi forces one attempt.
    private static boolean connectBackoffActive() {
        if (forceAutoEnableNext) return false;
        if (lastConnectFailMs == 0) return false;
        long window = 30000L << Math.min(connectFailStreak, 4);
        if (window > 300000L) window = 300000L;
        return System.currentTimeMillis() - lastConnectFailMs
                < window;
    }

    private static void connectLocked(Context ctx) throws Exception {
        if (socket != null && socket.isConnected() && !socket.isClosed()) return;
        // Fix205 plain-first: opt-in plain 5555 before TLS cached
        // port, mDNS, auto-enable rounds and the TLS backoff
        // gate, on every connect/reconnect/keepalive.
        if (tryPlainAdb5555(ctx)) return;
        if (connectBackoffActive()) {
            throw new IOException("Wireless reconnect backing off"
                    + " after repeated adbd failures; rate writes"
                    + " use Modify/Shizuku fallback meanwhile");
        }
        closeLocked();
        int cached = prefs(ctx).getInt(PREF_PORT, 0);
        Exception last = null;
        // Fix200: always log the state first, so a failure log
        // shows exactly which piece is missing (paired / cached
        // port / grant / Global keys) instead of a bare not-found.
        boolean grant = hasSecureSettings(ctx);
        log(ctx, "Wireless connect: state paired=" + isPaired(ctx)
                + " cachedPort=" + cached + " grant=" + grant
                + " adb_wifi_enabled="
                + globalInt(ctx, "adb_wifi_enabled")
                + " adb_enabled=" + globalInt(ctx, "adb_enabled"));
        if (!grant) grant = tryGrantViaShizuku(ctx);
        // Fix199: before connecting, if the grant is held, ask
        // Android to turn Wireless debugging back on and give adbd
        // a moment to start, then cached port / mDNS as before.
        // keepAliveTick reconnects go through here too.
        boolean autoEnable = writeAutoEnableKeys(ctx, 1);
        if (autoEnable) sleepQuiet(1500);
        if (cached > 0) {
            try {
                openConnection(ctx, cached);
                return;
            } catch (Exception e) {
                last = e;
                closeLocked();
                log(ctx, "Wireless connect: saved port " + cached
                        + " failed (" + shortErr(e) + "), searching");
            }
        }
        int port = discoverPort(ctx, "_adb-tls-connect._tcp", 3000);
        int retryPort = port > 0 ? port : cached;
        if (port > 0 && port != cached) {
            try {
                openConnection(ctx, port);
                return;
            } catch (Exception e) {
                last = e;
                closeLocked();
                log(ctx, "Wireless connect: discovered port " + port
                        + " failed (" + shortErr(e) + ")");
            }
        }
        // Fix198: mDNS needs Wi-Fi; with Wi-Fi off discovery fails
        // even though adbd may still listen on loopback. Retry the
        // cached port last and never erase it.
        if (cached > 0) {
            try {
                openConnection(ctx, cached);
                return;
            } catch (Exception e) {
                last = e;
                closeLocked();
            }
        }
        // Fix205: plain 5555 already tried first at connect
        // start; no late plain attempt after TLS cached/mDNS.
        // Fix199: auto re-enable loop. Android can take a few
        // seconds to start adbd after adb_wifi_enabled=1 (and on
        // some builds only starts it once Wi-Fi state settles), so
        // rewrite the keys, wait for adbd, and retry the known port
        // twice more. Throttled to once per 30s so rate writes and
        // the 45s keepalive do not stack long waits.
        // Fix200: rounds run whenever the grant is held, even with
        // no cached port (the phone-log case): toggle the keys,
        // wait, then cached port and mDNS rediscovery, because a
        // restarted adbd listens on a new random port.
        if (autoEnable && plainRecentlyOk205(ctx)) {
            // Fix205: TLS rounds skipped while plain worked
            // recently; fallback rounds only after plain failed
            // and has not worked lately.
            log(ctx, "Wireless plain-first: TLS auto-enable"
                    + " rounds skipped (plain 5555 worked"
                    + " recently)");
        } else if (autoEnable) {
            if (autoEnableLoopDue()) {
                for (int round = 2; round <= 3; round++) {
                    writeAutoEnableKeys(ctx, round);
                    sleepQuiet(2500);
                    int[] candidates = new int[]{retryPort, cached,
                            discoverPort(ctx,
                                    "_adb-tls-connect._tcp", 4000)};
                    for (int cand : candidates) {
                        if (cand <= 0) continue;
                        try {
                            openConnection(ctx, cand);
                            log(ctx, "Wireless auto-enable: adbd"
                                    + " back on round " + round
                                    + " port " + cand);
                            return;
                        } catch (Exception e) {
                            last = e;
                            closeLocked();
                        }
                    }
                    // Fix205 quiet: no per-round log spam; the
                    // single backing-off line below is the one
                    // quiet failure for this window.
                }
            }
            // Fix205 quiet: retry-loop throttled not logged.
        }
        // Fix203: arm the backoff so keepalive/rate retries stop
        // re-running full rounds every few seconds.
        lastConnectFailMs = System.currentTimeMillis();
        if (connectFailStreak < 10) connectFailStreak++;
        log(ctx, "Wireless connect: failed, backing off (streak "
                + connectFailStreak + "); rate writes fall back"
                + " to Modify/Shizuku meanwhile");
        throw new IOException(autoEnable
                ? "Wireless debugging not found (auto re-enable"
                        + " tried; Android may still need Wi-Fi on"
                        + " for first start, or turn Wireless"
                        + " debugging on in Developer options)"
                : "Wireless debugging not found. One-time setup:"
                        + " turn Wi-Fi and Wireless debugging on"
                        + " once and tap Test connection, or keep"
                        + " Shizuku running and authorized; after"
                        + " that MiraHz turns Wireless debugging"
                        + " back on by itself, no pairing again");
    }

    private static void openConnection(Context ctx, int port) throws Exception {
        if (!quietConnectLog) {
            log(ctx, "Wireless connect: 127.0.0.1:" + port);
        }
        Socket plain = new Socket();
        plain.setTcpNoDelay(true);
        try { plain.setKeepAlive(true); } catch (Throwable ignored) {}
        plain.connect(new InetSocketAddress("127.0.0.1", port), 2500);
        plain.setSoTimeout(10000);
        InputStream pin = plain.getInputStream();
        OutputStream pout = plain.getOutputStream();
        byte[] banner = "host::features=shell_v2,cmd\0"
                .getBytes(StandardCharsets.UTF_8);
        writeMsg(pout, A_CNXN, 0x01000001, 256 * 1024, banner);
        Msg reply = readMsg(pin);
        KeyPair kp = loadOrCreateKey(ctx);
        if (reply.command == A_STLS) {
            writeMsg(pout, A_STLS, reply.arg0, 0, null);
            SSLSocket ssl = wrapTls(ctx, plain, "127.0.0.1", port);
            socket = ssl;
            in = ssl.getInputStream();
            out = ssl.getOutputStream();
            Msg cnxn = readMsg(in);
            if (cnxn.command != A_CNXN) {
                throw new IOException("expected CNXN after TLS, got "
                        + Integer.toHexString(cnxn.command)
                        + " (pairing may be revoked)");
            }
        } else if (reply.command == A_AUTH && reply.arg0 == AUTH_TOKEN) {
            // Legacy plain ADB (e.g. tcpip port). Sign, then offer key.
            writeMsg(pout, A_AUTH, AUTH_SIGNATURE, 0, signToken(kp, reply.data));
            Msg second = readMsg(pin);
            if (second.command == A_AUTH) {
                writeMsg(pout, A_AUTH, AUTH_RSAPUBLICKEY, 0, adbPublicKeyBytes(kp));
                second = readMsg(pin);
            }
            if (second.command != A_CNXN) {
                throw new IOException("ADB auth refused");
            }
            socket = plain;
            in = pin;
            out = pout;
        } else if (reply.command == A_CNXN) {
            socket = plain;
            in = pin;
            out = pout;
        } else {
            throw new IOException("unexpected ADB reply "
                    + Integer.toHexString(reply.command));
        }
        connectedPort = port;
        lastActivityMs = System.currentTimeMillis();
        try { socket.setSoTimeout(0); } catch (Throwable ignored) {}
        SharedPreferences.Editor ed = prefs(ctx).edit()
                .putLong(PREF_LAST_OK, System.currentTimeMillis())
                .putString(PREF_LAST_ERR, "");
        if (port != 5555) ed.putInt(PREF_PORT, port);
        ed.apply();
        log(ctx, "Wireless connect: connected (persistent, port " + port + ")");
        connectedFlag = true;
        lastConnectFailMs = 0;
        connectFailStreak = 0;
        grantSecureSettingsLocked(ctx);
        startKeepAlive(ctx);
    }

    private static final class ShellResult {
        int rc = -1;
        String stdout = "";
        String stderr = "";
    }

    private static ShellResult shellLocked(Context ctx, String command) throws Exception {
        try { if (socket != null) socket.setSoTimeout(15000); }
        catch (Throwable ignored) {}
        try {
        int localId = nextLocalId++;
        if (nextLocalId > 1000000) nextLocalId = 1;
        byte[] dest = ("shell,v2,raw:" + command + "\0")
                .getBytes(StandardCharsets.UTF_8);
        writeMsg(out, A_OPEN, localId, 0, dest);
        int remoteId = 0;
        ByteArrayOutputStream stdout = new ByteArrayOutputStream();
        ByteArrayOutputStream stderr = new ByteArrayOutputStream();
        ByteArrayOutputStream pending = new ByteArrayOutputStream();
        ShellResult result = new ShellResult();
        boolean plainFallback = false;
        int guard = 0;
        while (guard++ < 500) {
            Msg m = readMsg(in);
            if (m.command == A_OKAY) {
                remoteId = m.arg0;
            } else if (m.command == A_WRTE) {
                remoteId = m.arg0;
                writeMsg(out, A_OKAY, localId, remoteId, null);
                pending.write(m.data);
                // Parse shell_v2 frames: id(1) + length(4 LE) + payload.
                byte[] buf = pending.toByteArray();
                int off = 0;
                while (buf.length - off >= 5) {
                    int id = buf[off] & 0xff;
                    int len = le32(buf, off + 1);
                    if (len < 0 || len > 1024 * 1024) { plainFallback = true; break; }
                    if (buf.length - off - 5 < len) break;
                    if (id == 1) stdout.write(buf, off + 5, len);
                    else if (id == 2) stderr.write(buf, off + 5, len);
                    else if (id == 3 && len >= 1) result.rc = buf[off + 5] & 0xff;
                    off += 5 + len;
                }
                pending.reset();
                if (!plainFallback && off < buf.length) {
                    pending.write(buf, off, buf.length - off);
                }
                if (plainFallback) stdout.write(m.data);
            } else if (m.command == A_CLSE) {
                try { writeMsg(out, A_CLSE, localId, m.arg0, null); }
                catch (Throwable ignored) {}
                break;
            }
        }
        if (result.rc < 0 && plainFallback) result.rc = 0;
        result.stdout = new String(stdout.toByteArray(), StandardCharsets.UTF_8);
        result.stderr = new String(stderr.toByteArray(), StandardCharsets.UTF_8);
        lastActivityMs = System.currentTimeMillis();
        return result;
        } finally {
            try { if (socket != null) socket.setSoTimeout(0); }
            catch (Throwable ignored) {}
        }
    }

    /** Run commands as shell. NOT_HANDLED when not paired. */
    public static int runCommands(String[] commands) {
        Context ctx = appCtx();
        if (ctx == null || commands == null || !isPaired(ctx)) return NOT_HANDLED;
        if (isMainThread()) {
            // Connect/mDNS/grant/shell can take tens of seconds;
            // queue like ShizukuShell.run instead of freezing UI.
            log(ctx, "Rate writer: wireless commands queued in"
                    + " background (ANR guard)");
            runInBackground(0, ctx, commands, null, 0);
            return 0;
        }
        synchronized (LOCK) {
            for (int attempt = 0; attempt < 2; attempt++) {
                try {
                    connectLocked(ctx);
                    int rc = 0;
                    for (String command : commands) {
                        if (command == null || command.length() == 0) continue;
                        ShellResult r = shellLocked(ctx, command);
                        log(ctx, "Rate writer: wireless shell rc=" + r.rc
                                + " cmd=" + command
                                + (r.stderr.length() > 0 ? " err=" + r.stderr.trim() : ""));
                        if (r.rc != 0) rc = r.rc;
                    }
                    prefs(ctx).edit()
                            .putLong(PREF_LAST_OK, System.currentTimeMillis())
                            .putString(PREF_LAST_ERR, "").apply();
                    return rc;
                } catch (Throwable t) {
                    closeLocked();
                    lastError = shortErr(t);
                    log(ctx, "Rate writer: wireless failed attempt " + (attempt + 1)
                            + ": " + lastError);
                    if (attempt == 1) {
                        prefs(ctx).edit().putString(PREF_LAST_ERR, lastError).apply();
                        return -1;
                    }
                    // Fix198: keep cached port; retry uses it first,
                    // mDNS only as fallback (Wi-Fi may be off).
                }
            }
            return -1;
        }
    }

    /** captureShizukuOnly-compatible: "rc\nstdout\nstderr" or null. */
    public static String capture(String command) {
        Context ctx = appCtx();
        if (ctx == null || command == null || !isPaired(ctx)) return null;
        if (isMainThread()) {
            // Result is needed synchronously, so refuse rather than
            // block UI on connect/mDNS/shell; caller falls back.
            log(ctx, "Wireless shell: main-thread capture refused"
                    + " (ANR guard), background caller required");
            return null;
        }
        synchronized (LOCK) {
            for (int attempt = 0; attempt < 2; attempt++) {
                try {
                    connectLocked(ctx);
                    ShellResult r = shellLocked(ctx, command);
                    log(ctx, "Wireless shell rc=" + r.rc + " cmd=" + command);
                    return r.rc + "\n" + r.stdout + "\n" + r.stderr;
                } catch (Throwable t) {
                    closeLocked();
                    lastError = shortErr(t);
                    if (shouldLogFailure(lastError)) log(ctx, "Wireless shell failed: " + lastError);
                    prefs(ctx).edit()
                            .putString(PREF_LAST_ERR, lastError).apply();
                }
            }
            return "-1\n\n" + lastError;
        }
    }

    public static String testConnection(Context ctx) {
        if (isMainThread()) {
            log(ctx, "Wireless test: main-thread call queued in"
                    + " background (ANR guard)");
            runInBackground(1, ctx, null, null, 0);
            return "Testing in background, please wait";
        }
        if (!isPaired(ctx)) return "Not paired yet";
        forceAutoEnableNext = true;
        forcePlainNext = true;
        String result = capture("echo mirahz-wireless-ok");
        if (result != null && result.contains("mirahz-wireless-ok")) {
            return "Connected. Wireless writer is working"
                    + (hasSecureSettings(ctx)
                            ? ". Auto re-enable armed"
                            : ". One-time auto re-enable permission"
                                    + " not granted yet");
        }
        return "Could not connect: " + (lastError.length() > 0
                ? lastError : "check Wireless debugging is on");
    }

    public static void forget(Context ctx) {
        pairedCache = 0;
        connectedFlag = false;
        if (isMainThread()) {
            // Waiting for LOCK here froze the dialog click during
            // a background connect. Forget in background instead.
            log(ctx, "Wireless: forget queued in background"
                    + " (ANR guard)");
            runInBackground(3, ctx, null, null, 0);
            return;
        }
        synchronized (LOCK) {
            closeLocked();
        }
        try { keyFile(ctx).delete(); } catch (Throwable ignored) {}
        try { pubFile(ctx).delete(); } catch (Throwable ignored) {}
        try { certFile(ctx).delete(); } catch (Throwable ignored) {}
        prefs(ctx).edit().putBoolean(PREF_PAIRED, false)
                .putInt(PREF_PORT, 0).putString(PREF_LAST_ERR, "")
                .putBoolean("dr_wireless_plain5555_optin", false)
                .apply();
        // Fix203: also clear the plain-ADB 5555 property so adbd
        // does not stay reachable on the local network.
        lastConnectFailMs = 0;
        connectFailStreak = 0;
        lastPlainAdbTryMs = 0;
        lastPlainOkMs = 0;
        lastPlainFailMs = 0;
        int rc = runViaShizuku(ctx,
                "setprop service.adb.tcp.port -1"
                + "; setprop ctl.restart adbd");
        log(ctx, rc == 0 ? "Wireless: pairing forgotten on this"
                + " app (plain-ADB 5555 cleared rc=0, opt-in off)"
                : "Wireless: pairing forgotten on this app, but"
                + " plain-ADB 5555 could NOT be cleared (rc=" + rc
                + "). It may still be open on the local network;"
                + " keep Shizuku running and authorized and tap"
                + " Forget again, or restart the phone. Opt-in"
                + " is off.");
    }

    // ------------------------------------------------------------ auto code capture
    // Privacy rules: this only runs after the user taps the easy
    // pairing button (consent), only for 3 minutes, only on the
    // system Settings package, and only extracts a 6-digit pairing
    // code and IP:port from a screen that mentions pairing. The
    // code and screen text are never logged or stored. Manual code
    // entry always remains available.

    private static volatile long pairingPendingUntil = 0;
    private static volatile boolean autoPairRunning = false;
    private static volatile String lastAutoCodeHash = "";

    public static void startEasyPairing(Context ctx) {
        pairingPendingUntil = System.currentTimeMillis() + 3 * 60 * 1000;
        log(ctx, "Wireless pairing: easy pairing started by user "
                + "(auto code capture armed for 3 minutes, Settings only)");
        showPairingNotification(ctx,
                "Open Wireless debugging, tap Pair device with pairing code. "
                        + "MiraHz will read the code from that screen, or "
                        + "type it here.");
        openDeveloperSettings(ctx);
    }

    public static void onAccessibilityEvent(Context ctx,
            android.view.accessibility.AccessibilityEvent event) {
        try {
            if (ctx == null || event == null) return;
            if (!pairingPending()) return;
            if (autoPairRunning) return;
            CharSequence pkgCs = event.getPackageName();
            if (pkgCs == null) return;
            String pkg = pkgCs.toString();
            if (!"com.android.settings".equals(pkg)) return;
            if (!(ctx instanceof android.accessibilityservice.AccessibilityService)) {
                return;
            }
            android.view.accessibility.AccessibilityNodeInfo root =
                    ((android.accessibilityservice.AccessibilityService) ctx)
                            .getRootInActiveWindow();
            if (root == null) return;
            StringBuilder sb = new StringBuilder();
            collectText(root, sb, 0);
            try { root.recycle(); } catch (Throwable ignored) {}
            String text = sb.toString();
            String lower = text.toLowerCase(java.util.Locale.US);
            if (!lower.contains("pair")) return;
            int port = 0;
            java.util.regex.Matcher ipMatcher = java.util.regex.Pattern
                    .compile("(\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}):(\\d{4,5})")
                    .matcher(text);
            if (ipMatcher.find()) {
                try { port = Integer.parseInt(ipMatcher.group(2)); }
                catch (Throwable ignored) {}
            }
            java.util.regex.Matcher codeMatcher = java.util.regex.Pattern
                    .compile("(?<!\\d)(\\d{6})(?!\\d)").matcher(text);
            String code = null;
            while (codeMatcher.find()) {
                String candidate = codeMatcher.group(1);
                if (port > 0 && candidate.equals(String.valueOf(port))) continue;
                code = candidate;
                break;
            }
            if (code == null) return;
            String hash = String.valueOf(code.hashCode());
            if (hash.equals(lastAutoCodeHash)) return;
            lastAutoCodeHash = hash;
            autoPairRunning = true;
            pairingPendingUntil = 0;
            final Context app = ctx.getApplicationContext();
            final String pairCode = code;
            final int pairPort = port;
            log(app, "Wireless pairing: code captured from Settings pairing "
                    + "screen (code not logged), pairing now");
            new Thread(new Runnable() {
                public void run() {
                    String error = pair(app, pairCode, pairPort);
                    autoPairRunning = false;
                    if (error == null) {
                        showResultNotification(app,
                                "Wireless paired. MiraHz can now write rates "
                                        + "without Shizuku.");
                        toast(app, "Wireless paired");
                        new Thread(new Runnable() {
                            public void run() { testConnection(app); }
                        }).start();
                    } else {
                        showPairingNotification(app,
                                "Auto pairing failed: " + error
                                        + " Type the code here to retry.");
                        toast(app, error);
                    }
                }
            }).start();
        } catch (Throwable t) {
            Log.w(TAG, "auto capture failed", t);
        }
    }

    private static boolean pairingPending() {
        return System.currentTimeMillis() <= pairingPendingUntil;
    }

    private static void collectText(
            android.view.accessibility.AccessibilityNodeInfo node,
            StringBuilder sb, int depth) {
        if (node == null || depth > 12 || sb.length() > 8000) return;
        CharSequence t = node.getText();
        if (t != null) sb.append(t).append('\n');
        CharSequence cd = node.getContentDescription();
        if (cd != null) sb.append(cd).append('\n');
        for (int i = 0; i < node.getChildCount(); i++) {
            android.view.accessibility.AccessibilityNodeInfo child = node.getChild(i);
            if (child != null) {
                collectText(child, sb, depth + 1);
                try { child.recycle(); } catch (Throwable ignored) {}
            }
        }
    }

    // ------------------------------------------------------------ notifications

    private static final int NOTIF_ID = 19101;
    private static final String CHANNEL = "mirahz_wireless";

    private static NotificationManager notifManager(Context ctx) {
        NotificationManager nm = (NotificationManager)
                ctx.getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm != null && Build.VERSION.SDK_INT >= 26) {
            NotificationChannel channel = new NotificationChannel(CHANNEL,
                    "Wireless pairing", NotificationManager.IMPORTANCE_HIGH);
            nm.createNotificationChannel(channel);
        }
        return nm;
    }

    private static void showPairingNotification(Context ctx, String text) {
        try {
            NotificationManager nm = notifManager(ctx);
            if (nm == null) return;
            RemoteInput remoteInput = new RemoteInput.Builder("pairing_code")
                    .setLabel("6-digit pairing code")
                    .build();
            Intent intent = new Intent(ctx, PairReceiver.class);
            intent.setAction("com.rrs.dravion.WIRELESS_PAIR_CODE");
            PendingIntent pending = PendingIntent.getBroadcast(ctx, 191,
                    intent, PendingIntent.FLAG_UPDATE_CURRENT
                            | PendingIntent.FLAG_MUTABLE);
            Notification.Action action = new Notification.Action.Builder(
                    null, "Enter code", pending)
                    .addRemoteInput(remoteInput).build();
            Notification notification = new Notification.Builder(ctx, CHANNEL)
                    .setSmallIcon(android.R.drawable.stat_sys_data_bluetooth)
                    .setContentTitle("MiraHz wireless pairing")
                    .setContentText(text)
                    .setStyle(new Notification.BigTextStyle().bigText(text))
                    .setAutoCancel(false)
                    .setOngoing(true)
                    .setVisibility(Notification.VISIBILITY_PUBLIC)
                    .setPriority(Notification.PRIORITY_HIGH)
                    .setCategory(Notification.CATEGORY_STATUS)
                    .setShowWhen(false)
                    .addAction(action)
                    .build();
            nm.notify(NOTIF_ID, notification);
        } catch (Throwable t) {
            Log.w(TAG, "pairing notification failed", t);
        }
    }

    private static void showResultNotification(Context ctx, String text) {
        try {
            NotificationManager nm = notifManager(ctx);
            if (nm == null) return;
            Notification notification = new Notification.Builder(ctx, CHANNEL)
                    .setSmallIcon(android.R.drawable.stat_sys_data_bluetooth)
                    .setContentTitle("MiraHz wireless")
                    .setContentText(text)
                    .setStyle(new Notification.BigTextStyle().bigText(text))
                    .setAutoCancel(true)
                    .build();
            nm.notify(NOTIF_ID, notification);
        } catch (Throwable ignored) {}
    }

    public static final class PairReceiver extends BroadcastReceiver {
        public void onReceive(final Context ctx, Intent intent) {
            try {
                Bundle results = RemoteInput.getResultsFromIntent(intent);
                CharSequence codeCs = results == null
                        ? null : results.getCharSequence("pairing_code");
                if (codeCs == null) return;
                final String code = codeCs.toString().replaceAll("[^0-9]", "");
                final Context app = ctx.getApplicationContext();
                if (code.length() != 6) {
                    showPairingNotification(app,
                            "Code must be 6 digits. Type the code here.");
                    return;
                }
                log(app, "Wireless pairing: code received from "
                        + "notification (code not logged)");
                showResultNotification(app, "Pairing, please wait");
                new Thread(new Runnable() {
                    public void run() {
                        String error = pair(app, code, 0);
                        if (error == null) {
                            showResultNotification(app,
                                    "Wireless paired. MiraHz can now write "
                                            + "rates without Shizuku.");
                            toast(app, "Wireless paired");
                            testConnection(app);
                        } else {
                            showPairingNotification(app, error
                                    + " Type the code here to retry.");
                            toast(app, error);
                        }
                    }
                }).start();
            } catch (Throwable t) {
                Log.w(TAG, "pair receiver failed", t);
            }
        }
    }

    private static void toast(final Context ctx, final String text) {
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            public void run() {
                Toast.makeText(ctx, text, Toast.LENGTH_LONG).show();
            }
        });
    }

    public static void openDeveloperSettings(Context ctx) {
        try {
            Intent intent = new Intent(Settings.ACTION_APPLICATION_DEVELOPMENT_SETTINGS);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(intent);
        } catch (Throwable t) {
            try {
                Intent intent = new Intent(Settings.ACTION_SETTINGS);
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                ctx.startActivity(intent);
            } catch (Throwable ignored) {}
            toast(ctx, "Open Settings, Developer options, Wireless debugging");
        }
    }

    // ------------------------------------------------------------ settings UI

    public static void bindSettings(final Activity activity, View root) {
        if (!isMainThread()) {
            new Handler(Looper.getMainLooper()).post(
                    new BackgroundRunnable(5, activity, null, null, 0,
                            root));
            return;
        }
        try {
            if (activity == null || root == null) return;
            int rowId = DravionUi.id(activity, "dr_wireless_row");
            if (rowId == 0) return;
            View row = root.findViewById(rowId);
            if (row == null) return;
            row.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    showDialog(activity);
                }
            });
            refreshSettings(activity);
        } catch (Throwable t) {
            Log.w(TAG, "bindSettings failed", t);
        }
    }

    public static void refreshSettings(Activity activity) {
        if (!isMainThread()) {
            new Handler(Looper.getMainLooper()).post(
                    new BackgroundRunnable(4, activity, null, null, 0,
                            null));
            return;
        }
        if (!activityAlive(activity)) return;
        try {
            if (activity == null) return;
            int subId = DravionUi.id(activity, "dr_wireless_sub");
            int valueId = DravionUi.id(activity, "dr_wireless_value");
            if (subId != 0) {
                TextView sub = (TextView) activity.findViewById(subId);
                if (sub != null) sub.setText(statusText(activity));
            }
            if (valueId != 0) {
                TextView value = (TextView) activity.findViewById(valueId);
                if (value != null) value.setText(isPaired(activity) ? "On" : "Off");
            }
        } catch (Throwable ignored) {}
    }

    private static int dp(Context ctx, int value) {
        return (int) (value * ctx.getResources().getDisplayMetrics().density + 0.5f);
    }

    // Fix193: themed colours. The old dialog used plain programmatic
    // views with the default (white-on-light) text colour and square
    // grey stock buttons, bypassing the shared bottom sheet, so all
    // body text was invisible in Light theme (user screenshot).
    // Resolve the app theme attrs explicitly so Light/Dark/AMOLED
    // and the chosen accent all match the rest of the app.
    private static int textColor(Context ctx) {
        return DravionUi.colorAttr(ctx, null,
                android.R.attr.textColorPrimary,
                DravionUi.effectiveDark(ctx) ? 0xFFE9EFE0 : 0xFF171C11);
    }

    private static int mutedColor(Context ctx) {
        return DravionUi.colorAttr(ctx, "drMuted", 0,
                DravionUi.effectiveDark(ctx) ? 0xFFBCC7AD : 0xFF5F6656);
    }

    private static android.graphics.drawable.GradientDrawable rounded(
            Context ctx, int fill, int stroke) {
        android.graphics.drawable.GradientDrawable d =
                new android.graphics.drawable.GradientDrawable();
        d.setShape(android.graphics.drawable.GradientDrawable.RECTANGLE);
        d.setCornerRadius(dp(ctx, 24));
        d.setColor(fill);
        if (stroke != 0) d.setStroke(dp(ctx, 1), stroke);
        return d;
    }

    private static TextView label(Context ctx, String text, float size, boolean bold) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(size);
        tv.setTextColor(bold ? textColor(ctx) : mutedColor(ctx));
        tv.setLineSpacing(0, 1.15f);
        if (bold) tv.setTypeface(tv.getTypeface(), android.graphics.Typeface.BOLD);
        return tv;
    }

    private static Button button(Context ctx, String text, boolean primary) {
        Button b = new Button(ctx);
        b.setText(text);
        b.setAllCaps(false);
        b.setTextSize(15);
        b.setMinHeight(dp(ctx, 52));
        b.setGravity(Gravity.CENTER);
        b.setStateListAnimator(null);
        if (primary) {
            b.setTextColor(DravionAccent.onPrimary(ctx));
            b.setBackground(rounded(ctx, DravionAccent.primary(ctx), 0));
        } else {
            b.setTextColor(textColor(ctx));
            b.setBackground(rounded(ctx, DravionAccent.pale(ctx),
                    DravionUi.colorAttr(ctx, "drOutline", 0, 0xFFC4CCB6)));
        }
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(ctx, 10);
        b.setLayoutParams(lp);
        return b;
    }

    private static EditText input(Context ctx, String hint) {
        EditText e = new EditText(ctx);
        e.setHint(hint);
        e.setInputType(InputType.TYPE_CLASS_NUMBER);
        e.setSingleLine(true);
        e.setTextSize(15);
        e.setTextColor(textColor(ctx));
        e.setHintTextColor(mutedColor(ctx));
        e.setMinHeight(dp(ctx, 52));
        int pad = dp(ctx, 16);
        e.setPadding(pad, dp(ctx, 8), pad, dp(ctx, 8));
        e.setBackground(rounded(ctx,
                DravionUi.colorAttr(ctx, "drCardInner", 0,
                        DravionUi.effectiveDark(ctx)
                                ? 0xFF2E3826 : 0xFFFCFDFA),
                DravionUi.colorAttr(ctx, "drOutline", 0, 0xFFC4CCB6)));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(ctx, 10);
        e.setLayoutParams(lp);
        return e;
    }

    // Fix193: Start easy pairing permission guide. Notification
    // code entry (pickup) works without Accessibility; auto code
    // capture needs it. Ask short, guide to the exact screen,
    // keep the notification armed either way.
    private static void startEasyPairingFromUi(final Activity activity,
            final AlertDialog dialog, final TextView status) {
        final Context ctx = activity;
        try {
            NotificationManager nm = notifManager(ctx);
            if (nm != null && Build.VERSION.SDK_INT >= 24
                    && !nm.areNotificationsEnabled()) {
                toast(ctx, "Permission needed: Notifications");
                status.setText("Permission needed: Notifications. "
                        + "Turn them on, then tap Start easy pairing.");
                try {
                    Intent intent = new Intent(
                            Settings.ACTION_APP_NOTIFICATION_SETTINGS);
                    intent.putExtra(Settings.EXTRA_APP_PACKAGE,
                            ctx.getPackageName());
                    activity.startActivity(intent);
                } catch (Throwable t) {
                    openDeveloperSettings(ctx);
                }
                return;
            }
            if (!DravionEngine.isAccessibilityEnabled(ctx)) {
                // No Accessibility: same pairing, no new method.
                // Notification code entry is armed on top, then
                // straight to Developer options to turn Wireless
                // debugging on and get the pairing code.
                pairingPendingUntil =
                        System.currentTimeMillis() + 3 * 60 * 1000;
                showPairingNotification(ctx,
                        "Turn on Wireless debugging, tap Pair device "
                                + "with pairing code, then type the code "
                                + "here.");
                toast(ctx, "Type the pairing code in the notification");
                status.setText("Accessibility is off, so type the "
                        + "pairing code in the notification on top.");
                log(ctx, "Wireless pairing: Accessibility off, "
                        + "notification code entry armed, opening "
                        + "developer settings");
                dialog.dismiss();
                openDeveloperSettings(ctx);
                return;
            }
            dialog.dismiss();
            startEasyPairing(ctx);
        } catch (Throwable t) {
            Log.w(TAG, "startEasyPairingFromUi failed", t);
            startEasyPairing(ctx);
        }
    }

    public static void showDialog(final Activity activity) {
        if (!isMainThread()) {
            new Handler(Looper.getMainLooper()).post(
                    new BackgroundRunnable(6, activity, null, null, 0,
                            null));
            return;
        }
        if (!activityAlive(activity)) return;
        try {
            final Context ctx = activity;
            LinearLayout layout = new LinearLayout(ctx);
            layout.setOrientation(LinearLayout.VERTICAL);
            int pad = dp(ctx, 20);
            layout.setPadding(pad, pad, pad, pad);

            layout.addView(label(ctx, "Wireless debugging", 20, true));
            final TextView status = label(ctx, statusText(ctx), 14, true);
            status.setPadding(0, dp(ctx, 6), 0, dp(ctx, 6));
            layout.addView(status);
            layout.addView(label(ctx,
                    "Optional backup rate writer. Modify system settings "
                            + "is the main rate writer; pair once and "
                            + "MiraHz can also write rates over Wireless "
                            + "debugging, no computer needed.\n\n"
                            + "Easy pairing: tap the button below, turn on "
                            + "Wireless debugging, tap Pair device with "
                            + "pairing code. MiraHz reads only that code "
                            + "from the Settings screen for 3 minutes "
                            + "(Accessibility must be on), or type the code "
                            + "in the notification. Manual entry below "
                            + "always works.\n\n"
                            + "Note: after one successful connection "
                            + "(or through authorized Shizuku) MiraHz "
                            + "gets permission to try "
                            + "to turn Wireless debugging back on by "
                            + "itself after a restart or Wi-Fi change. "
                            + "Android may still need Wi-Fi on for the "
                            + "first start after a restart; if it does "
                            + "not come back, turn Wi-Fi and Wireless "
                            + "debugging on once and MiraHz reconnects "
                            + "by itself, no pairing again.\n\n"
                            + "Without Wi-Fi start is automatic; "
                            + "MiraHz never turns Wi-Fi off. INTERNET "
                            + "permission is only for the local "
                            + "connection to this phone; nothing is "
                            + "sent to any server.\n\n"
                            + "Warning: plain ADB 5555 without "
                            + "Wi-Fi is ON by default. While Wi-Fi "
                            + "is on, other devices on the same "
                            + "local network could reach port 5555. "
                            + "Forget pairing clears it.",
                    14, false));

            Button easy = button(ctx, "Start easy pairing", true);
            layout.addView(easy);
            Button devButton = button(ctx, "Open developer settings", false);
            layout.addView(devButton);
            // Fix206: Start-without-Wi-Fi + Plain ADB buttons
            // removed (user order); both internal default ON.

            final EditText codeInput = input(ctx, "6-digit pairing code");
            layout.addView(codeInput);
            final EditText portInput = input(ctx,
                    "Pairing port (optional, auto if empty)");
            layout.addView(portInput);
            Button pairButton = button(ctx, "Pair with this code", true);
            layout.addView(pairButton);
            Button testButton = button(ctx, "Test connection", false);
            layout.addView(testButton);
            Button forgetButton = button(ctx, "Forget pairing", false);
            layout.addView(forgetButton);

            ScrollView scroll = new ScrollView(ctx);
            scroll.addView(layout);
            // Shared sheet style (drSheet surface, dim, retint,
            // motion) -- same as every other MiraHz popup.
            final AlertDialog dialog = DravionUi.showBottomDialog(
                    new AlertDialog.Builder(ctx)
                            .setView(scroll)
                            .setNegativeButton("Close", null));
            try {
                Button close = dialog.getButton(
                        DialogInterface.BUTTON_NEGATIVE);
                if (close != null) {
                    close.setAllCaps(false);
                    close.setTextColor(DravionAccent.primary(ctx));
                }
            } catch (Throwable ignored) {}

            easy.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    startEasyPairingFromUi(activity, dialog, status);
                }
            });
            devButton.setOnClickListener(new DevSettingsClick(ctx, dialog));
            pairButton.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    final String code = codeInput.getText().toString().trim();
                    int port = 0;
                    try {
                        port = Integer.parseInt(portInput.getText().toString().trim());
                    } catch (Throwable ignored) {}
                    final int pairPort = port;
                    status.setText("Pairing, please wait");
                    new Thread(new Runnable() {
                        public void run() {
                            final String error = pair(ctx, code, pairPort);
                            activity.runOnUiThread(new Runnable() {
                                public void run() {
                                    if (!activityAlive(activity)) return;
                                    status.setText(error == null
                                            ? "Paired. Testing connection"
                                            : error);
                                    refreshSettings(activity);
                                }
                            });
                            if (error == null) {
                                final String test = testConnection(ctx);
                                activity.runOnUiThread(new Runnable() {
                                    public void run() {
                                        if (!activityAlive(activity)) return;
                                        status.setText(test);
                                        refreshSettings(activity);
                                    }
                                });
                            }
                        }
                    }).start();
                }
            });
            testButton.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    status.setText("Testing, please wait");
                    new Thread(new Runnable() {
                        public void run() {
                            final String test = testConnection(ctx);
                            activity.runOnUiThread(new Runnable() {
                                public void run() {
                                    if (!activityAlive(activity)) return;
                                    status.setText(test);
                                    refreshSettings(activity);
                                }
                            });
                        }
                    }).start();
                }
            });
            forgetButton.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    forget(ctx);
                    status.setText("Forgetting pairing in background."
                            + " Plain ADB 5555 clear result will be"
                            + " in Diagnostics; if it could not be"
                            + " cleared, keep Shizuku authorized and"
                            + " Forget again or restart the phone."
                            + " Also remove MiraHz under Wireless"
                            + " debugging paired devices if you want"
                            + " the phone to forget it too");
                    status.postDelayed(new BackgroundRunnable(4,
                            activity, null, null, 0, null), 1000);
                    status.postDelayed(new BackgroundRunnable(4,
                            activity, null, null, 0, null), 4000);
                }
            });
            dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
                public void onDismiss(DialogInterface d) {
                    refreshSettings(activity);
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "showDialog failed", t);
            toast(activity, "Could not open Wireless debugging setup");
        }
    }
}
