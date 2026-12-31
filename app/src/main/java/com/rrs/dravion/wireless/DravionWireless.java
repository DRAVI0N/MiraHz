package com.rrs.dravion.wireless;

// MiraHz wireless-debugging rate writer, Java port of the Kotlin
// DravionWireless (itself the Fix229 Java implementation, original
// code, same behaviour). Written from the public ADB protocol
// description (24-byte message framing, STLS upgrade, shell_v2
// service) and the public pairing parameters (TLS 1.3, SPAKE2 over
// edwards25519 with the fixed M/N points, HKDF-SHA256 + AES-128-GCM
// PeerInfo exchange). No code was copied from Shizuku, LADB or any
// other app.
//
// INTERNET permission note: Android requires INTERNET even for
// loopback (127.0.0.1) sockets. MiraHz only ever connects to
// 127.0.0.1 (this phone's own adbd); mDNS discovery only reads the
// local wireless-debugging advertisement to learn its port. The
// pairing code is never logged or stored.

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
import android.content.pm.PackageManager;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.Icon;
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
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.rrs.dravion.EventLog;
import com.rrs.dravion.Prefs;
import com.rrs.dravion.ShellResult;
import com.rrs.dravion.shizuku.ShizukuShell;
import com.rrs.dravion.ui.UiKit;
import java.io.ByteArrayInputStream;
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
import java.security.Principal;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.SecureRandom;
import java.security.Signature;
import java.security.cert.Certificate;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.PKCS8EncodedKeySpec;
import java.security.spec.X509EncodedKeySpec;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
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

public final class DravionWireless {
    private static volatile long lastMainRefusalLogMs = 0;
    private static final String TAG = "DravionWireless";
    public static final int NOT_HANDLED = -999;

    private static final String PREF_PAIRED = "dr_wireless_paired";
    private static final String PREF_PORT = "dr_wireless_port";
    private static final String PREF_LAST_OK = "dr_wireless_last_ok";
    private static final String PREF_LAST_ERR = "dr_wireless_last_err";
    // Bug57: pinned adbd TLS server certificate fingerprint (SHA-256),
    // captured at pairing; a different cert later = fake adbd or a
    // pairing reset, and the connection is refused.
    private static final String PREF_SERVER_FP = "dr_wireless_server_fp";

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
    private static InputStream inp;
    private static OutputStream outp;
    private static int nextLocalId = 1;
    private static volatile String lastError = "";
    // Fix198: persistent connection. Once connected over loopback the
    // socket must survive Wi-Fi off (127.0.0.1 needs no Wi-Fi); the
    // cached port is never cleared on failure, and a keepalive thread
    // finds a dead socket before the next rate write does.
    private static int connectedPort = 0;
    private static long lastActivityMs = 0L;
    private static Thread keepAliveThread;
    private static long lastGuideNotifyMs = 0L;
    // Fix199: WRITE_SECURE_SETTINGS self-grant via the wireless shell
    // (pm grant), then MiraHz writes Settings.Global adb_wifi_enabled
    // / adb_enabled itself to turn Wireless debugging back on.
    private static boolean secureGrantDone = false;
    private static long lastAutoEnableLoopMs = 0L;
    private static long lastShizukuGrantTryMs = 0L;
    private static boolean forceAutoEnableNext = false;
    // Fix202: LOCK is held for a whole connect (tens of seconds), so
    // nothing on the main thread may wait for it; UI reads volatile
    // flags only and blocking entry points queue/refuse off main.
    private static volatile boolean connectedFlag = false;
    private static volatile int pairedCache = -1;
    private static volatile Context appContext;
    // Fix203/205/206: reconnect backoff + plain-ADB 127.0.0.1:5555
    // route (default ON, explicit opt-out/Forget stores false).
    private static long lastConnectFailMs = 0L;
    private static int connectFailStreak = 0;
    private static long lastPlainAdbTryMs = 0L;
    private static long lastPlainOkMs = 0L;
    private static long lastPlainFailMs = 0L;
    private static boolean quietConnectLog = false;
    private static boolean forcePlainNext = false;
    private static long lastBackoffLogMs = 0L;
    // Bug21: Forget generation. Queued connect/pair work captures it
    // and rechecks inside LOCK, so Forget can never be resurrected
    // by work that was queued before it.
    private static final AtomicLong forgetGen = new AtomicLong(0);
    // Bug2: per-connect deadline (thread-local, LOCK is held by the
    // connecting thread). Apply-lane connects get a short budget so
    // they cannot block rate writes / Service OFF for minutes.
    private static final ThreadLocal<Long> DEADLINE_MS = new ThreadLocal<>();
    private static long grantLastTryMs = 0L;
    private static volatile String lastShellLogKey = "";
    private static volatile long lastShellLogMs = 0L;

    private static long remainingMs() {
        Long d = DEADLINE_MS.get();
        return d == null ? Long.MAX_VALUE : d - System.currentTimeMillis();
    }

    private static void checkDeadline(String step) throws IOException {
        if (remainingMs() <= 0) {
            throw new IOException("Wireless connect budget exceeded at " + step
                    + "; fallback writer used meanwhile, keepalive retries later");
        }
    }

    private static int boundedTimeout(int wantMs) {
        long r = remainingMs();
        if (r == Long.MAX_VALUE) return wantMs;
        return (int) Math.max(300L, Math.min((long) wantMs, r));
    }

    private static void sleepBounded(long ms) {
        long r = remainingMs();
        sleepQuiet(r == Long.MAX_VALUE ? ms : Math.min(ms, Math.max(0L, r)));
    }

    /**
     * Bug6: auto re-enable (writing adb_wifi_enabled=1 etc.) only
     * when the user actually chose Wireless with the service ON, or
     * explicitly tapped Test/pair. Keepalive must never turn back on
     * a Wireless debugging the user switched off while another
     * writer is chosen.
     */
    private static boolean autoEnableAllowed(Context ctx, boolean userInitiated) {
        if (!isPaired(ctx)) return false;
        if (userInitiated) return true;
        return "wireless".equals(Prefs.writer(ctx)) && Prefs.serviceOn(ctx);
    }

    public interface ConnectCallback { void onResult(boolean ok, String message); }

    private DravionWireless() {}

    // ------------------------------------------------------------ state

    private static SharedPreferences prefs(Context ctx) {
        return ctx.getSharedPreferences("dravion_diag", Context.MODE_PRIVATE);
    }

    private static void remember(Context ctx) {
        if (ctx == null) return;
        try { appContext = ctx.getApplicationContext(); } catch (Throwable ignored) {}
    }

    public static boolean isPaired(Context ctx) {
        if (ctx == null) return false;
        remember(ctx);
        int cached = pairedCache;
        if (cached >= 0) return cached == 1;
        boolean paired;
        try {
            paired = Prefs.boolSafe(prefs(ctx), PREF_PAIRED, false)
                    && keyFile(ctx).exists() && certFile(ctx).exists();
        } catch (Throwable t) { paired = false; }
        pairedCache = paired ? 1 : 0;
        return paired;
    }

    private static boolean isMainThread() {
        return Looper.myLooper() == Looper.getMainLooper();
    }

    public static boolean activityAlive(Activity activity) {
        return activity != null && !activity.isFinishing() && !activity.isDestroyed();
    }

    // Fix202 named background dispatcher. Modes: 0 runCommands, 1 test,
    // 2 pair, 3 forget, 4 refreshSettings, 5 bindSettings, 6 showDialog,
    // 7 log. Modes 4-6 are posted to the main looper.
    private static final class BackgroundRunnable implements Runnable {
        private final int mode;
        private final Context ctx;
        private final String[] commands;
        private final String text;
        private final int port;
        private final View root;

        BackgroundRunnable(int mode, Context ctx, String[] commands,
                String text, int port, View root) {
            this.mode = mode;
            this.ctx = ctx;
            this.commands = commands;
            this.text = text;
            this.port = port;
            this.root = root;
        }

        @Override public void run() {
            switch (mode) {
                case 0:
                    if (commands != null) runCommands(commands);
                    break;
                case 1:
                    if (ctx != null) testConnection(ctx);
                    break;
                case 2:
                    if (ctx != null) {
                        String error = pair(ctx, text, port);
                        if (error == null) {
                            testConnection(ctx);
                            toast(ctx, "Wireless paired");
                        } else {
                            toast(ctx, error);
                        }
                    }
                    break;
                case 3:
                    if (ctx != null) {
                        forget(ctx);
                        if (ctx instanceof Activity) refreshSettings((Activity) ctx);
                    }
                    break;
                case 4:
                    if (ctx instanceof Activity) refreshSettings((Activity) ctx);
                    break;
                case 5:
                    if (ctx instanceof Activity && root != null) {
                        bindSettings((Activity) ctx, root);
                    }
                    break;
                case 6:
                    if (ctx instanceof Activity) showDialog((Activity) ctx);
                    break;
                case 7:
                    if (text != null) log(ctx, text);
                    break;
                default:
                    break;
            }
        }
    }

    private static void runInBackground(int mode, Context ctx,
            String[] commands, String text, int port) {
        new Thread(new BackgroundRunnable(mode, ctx, commands, text, port, null),
                "mirahz-wireless-bg").start();
    }

    /** Volatile flag only, no LOCK wait (ANR-safe). */
    public static boolean isConnected() { return connectedFlag; }

    public static boolean writerReady(Context ctx) { return isPaired(ctx); }

    public static String statusText(Context ctx) {
        if (!isPaired(ctx)) return "Not paired - tap to set up";
        long ok = 0L;
        String err = "";
        try {
            ok = Prefs.longSafe(prefs(ctx), PREF_LAST_OK, 0);
            err = Prefs.stringSafe(prefs(ctx), PREF_LAST_ERR, "");
        } catch (Throwable ignored) {}
        if (connectedFlag) return "Paired - connected";
        if (!hasSecureSettings(ctx)) {
            return "Paired - one-time setup needed: turn Wi-Fi and"
                    + " Wireless debugging on once, tap Test"
                    + " connection (or keep Shizuku running and"
                    + " authorized). After that MiraHz can turn"
                    + " Wireless debugging back on by itself";
        }
        if (ok > 0 && (err == null || err.isEmpty())) {
            return "Paired - auto re-enable armed, will reconnect"
                    + " when needed";
        }
        if (err != null && !err.isEmpty()) {
            return "Paired - last try failed: " + err;
        }
        return "Paired - auto re-enable armed, will reconnect"
                + " when needed";
    }

    private static void log(Context ctx, String msg) {
        Log.i(TAG, msg);
        Context c = ctx != null ? ctx : appContext;
        if (c == null) return;
        if (isMainThread()) {
            // Event-log file write is synchronized; keep it off UI.
            runInBackground(7, c, null, msg, 0);
            return;
        }
        try { EventLog.log(c, "I", "Wireless", msg); } catch (Throwable ignored) {}
    }

    private static Context appCtx() { return appContext; }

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
        try (FileInputStream fis = new FileInputStream(f)) {
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            while (true) {
                int n = fis.read(buf);
                if (n <= 0) break;
                bos.write(buf, 0, n);
            }
            return bos.toByteArray();
        }
    }

    private static void writeAll(File f, byte[] data) throws IOException {
        try (FileOutputStream fos = new FileOutputStream(f)) {
            fos.write(data);
            fos.flush();
        }
    }

    private static KeyPair loadOrCreateKey(Context ctx) throws Exception {
        File kf = keyFile(ctx);
        File pf = pubFile(ctx);
        File cf = certFile(ctx);
        if (kf.exists() && pf.exists() && cf.exists()) {
            KeyFactory rsa = KeyFactory.getInstance("RSA");
            PrivateKey priv = rsa.generatePrivate(
                    new PKCS8EncodedKeySpec(readAll(kf)));
            PublicKey pub = rsa.generatePublic(
                    new X509EncodedKeySpec(readAll(pf)));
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

    private static byte[] bytes(int... v) {
        byte[] out = new byte[v.length];
        for (int i = 0; i < v.length; i++) out[i] = (byte) v[i];
        return out;
    }

    private static byte[] selfSignedCert(KeyPair kp) throws Exception {
        // sha256WithRSAEncryption OID 1.2.840.113549.1.1.11 + NULL params
        byte[] algId = der(0x30, concat(
                der(0x06, bytes(0x2a, 0x86, 0x48, 0x86, 0xf7, 0x0d, 0x01, 0x01, 0x0b)),
                der(0x05, new byte[0])));
        // Name: CN=MiraHz
        byte[] cn = der(0x0c, "MiraHz".getBytes(StandardCharsets.UTF_8));
        byte[] atv = der(0x30, concat(der(0x06, bytes(0x55, 0x04, 0x03)), cn));
        byte[] name = der(0x30, der(0x31, atv));
        byte[] serial = der(0x02, bytes(0x01));
        byte[] version = der(0xa0, der(0x02, bytes(0x02)));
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
                der(0x06, bytes(0x55, 0x1d, 0x13)),
                der(0x01, bytes(0xff)),
                der(0x04, der(0x30, new byte[0]))));
        byte[] ku = der(0x30, concat(
                der(0x06, bytes(0x55, 0x1d, 0x0f)),
                der(0x01, bytes(0xff)),
                der(0x04, der(0x03, bytes(0x05, 0xa0)))));
        byte[] eku = der(0x30, concat(
                der(0x06, bytes(0x55, 0x1d, 0x25)),
                der(0x04, der(0x30, der(0x06,
                        bytes(0x2b, 0x06, 0x01, 0x05, 0x05, 0x07, 0x03, 0x02))))));
        byte[] extensions = der(0xa3, der(0x30, concat(bc, ku, eku)));
        byte[] tbs = der(0x30, concat(version, serial, algId, name, validity,
                name, spki, extensions));
        Signature sig = Signature.getInstance("SHA256withRSA");
        sig.initSign(kp.getPrivate());
        sig.update(tbs);
        byte[] sigBytes = sig.sign();
        byte[] bitString = der(0x03, concat(bytes(0), sigBytes));
        return der(0x30, concat(tbs, algId, bitString));
    }

    private static final class ClientKeyManager implements X509KeyManager {
        private final Context ctx;
        private final KeyPair kp;
        private final X509Certificate cert;

        ClientKeyManager(Context ctx, KeyPair kp, X509Certificate cert) {
            this.ctx = ctx;
            this.kp = kp;
            this.cert = cert;
        }

        @Override public String[] getClientAliases(String keyType,
                Principal[] issuers) {
            return new String[]{"adb"};
        }
        @Override public String chooseClientAlias(String[] keyTypes,
                Principal[] issuers, Socket socket) {
            log(ctx, "Wireless TLS: presenting client certificate");
            return "adb";
        }
        @Override public String[] getServerAliases(String keyType,
                Principal[] issuers) {
            return null;
        }
        @Override public String chooseServerAlias(String keyType,
                Principal[] issuers, Socket socket) {
            return null;
        }
        @Override public X509Certificate[] getCertificateChain(String alias) {
            return new X509Certificate[]{cert};
        }
        @Override public PrivateKey getPrivateKey(String alias) {
            return kp.getPrivate();
        }
    }

    private static final class KeepAliveRunnable implements Runnable {
        private final Context app;
        KeepAliveRunnable(Context app) { this.app = app; }
        @Override public void run() {
            while (true) {
                // Service OFF: wake every 5 minutes, not 45s
                // (apply reconnects on demand meanwhile).
                long nap = Prefs.serviceOn(app) ? 45000L : 300000L;
                try { Thread.sleep(nap); }
                catch (InterruptedException e) { return; }
                // Bug6: keepalive only while paired AND Wireless is
                // the chosen writer. Service OFF pauses ticks (the
                // thread stays so OFF->ON resumes without reconnect
                // setup); writer change / Forget ends the thread.
                if (!isPaired(app)) return;
                if (!"wireless".equals(Prefs.writer(app))) return;
                // Battery switch checked BEFORE Service OFF: with
                // both off the thread must exit, not wake forever.
                if (!Prefs.battOn(app, Prefs.BATT_WIRELESS_KEEPALIVE)) return;
                if (!Prefs.serviceOn(app)) continue;
                // Turning keepalive back ON in Settings or a
                // restore calls refreshKeepAlive; a rate apply
                // still reconnects on demand either way.
                keepAliveTick(app);
            }
        }
    }

    private static final class DevSettingsClick implements View.OnClickListener {
        private final Context ctx;
        private final AlertDialog dialog;
        DevSettingsClick(Context ctx, AlertDialog dialog) {
            this.ctx = ctx;
            this.dialog = dialog;
        }
        @Override public void onClick(View v) {
            UiKit.vibrate(ctx);
            pairingPendingUntil = System.currentTimeMillis() + 3L * 60 * 1000;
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

    private static SSLContext sslContext(Context ctx) throws Exception {
        KeyPair kp = loadOrCreateKey(ctx);
        // Regenerate the cert from the same key every time (RSA
        // PKCS#1 v1.5 signing is deterministic, same bytes) so an
        // existing install picks up KeyUsage/EKU extensions without
        // changing the paired public key.
        byte[] certDer = selfSignedCert(kp);
        try { writeAll(certFile(ctx), certDer); } catch (Throwable ignored) {}
        CertificateFactory cf = CertificateFactory.getInstance("X.509");
        X509Certificate cert = (X509Certificate) cf.generateCertificate(
                new ByteArrayInputStream(certDer));
        // Fix197: do NOT use the platform default KeyManager. It
        // filters client aliases by adbd's acceptable-issuer list,
        // which does not contain our self-signed issuer, so it
        // offered NO client certificate and adbd aborted with
        // TLSV1_ALERT_CERTIFICATE_REQUIRED. Always present our one
        // paired identity, whatever issuers adbd asks for.
        KeyManager[] keyManagers = new KeyManager[]{
                new ClientKeyManager(ctx, kp, cert)};
        // adbd presents a self-signed cert, so the handshake itself
        // cannot use a CA trust store. Bug57 mitigation: the server
        // certificate fingerprint is pinned at pairing (SPAKE2-code
        // authenticated) and verified on every later TLS connect
        // (verifyOrPinServerCert); loopback only, mDNS gives only a
        // port, never an address we dial.
        TrustManager[] trustAll = new TrustManager[]{new X509TrustManager() {
            @Override public void checkClientTrusted(
                    X509Certificate[] chain, String authType) {}
            @Override public void checkServerTrusted(
                    X509Certificate[] chain, String authType) {}
            @Override public X509Certificate[] getAcceptedIssuers() {
                return new X509Certificate[0];
            }
        }};
        SSLContext sc = SSLContext.getInstance("TLS");
        sc.init(keyManagers, trustAll, new SecureRandom());
        return sc;
    }

    private static SSLSocket wrapTls(Context ctx, Socket plain, String host,
            int port) throws Exception {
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
        ssl.setSoTimeout(boundedTimeout(10000));
        ssl.startHandshake();
        try {
            log(ctx, "Wireless TLS: handshake ok protocol="
                    + ssl.getSession().getProtocol()
                    + " alpn=" + ssl.getApplicationProtocol());
        } catch (Throwable ignored) {}
        return ssl;
    }

    /** SHA-256 fingerprint of the TLS server certificate, or null. */
    private static String serverCertFp(SSLSocket ssl) {
        try {
            Certificate[] certs = ssl.getSession().getPeerCertificates();
            if (certs == null || certs.length == 0) return null;
            byte[] digest = MessageDigest.getInstance("SHA-256")
                    .digest(certs[0].getEncoded());
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) sb.append(String.format(Locale.US, "%02x", b));
            return sb.toString();
        } catch (Throwable t) { return null; }
    }

    /**
     * Bug57: verify the adbd server certificate against the pin from
     * pairing. No pin yet (install paired before pinning existed):
     * pin this first successful TLS connect (trust on first use,
     * loopback only) and verify from then on. Mismatch = refuse.
     */
    private static void verifyOrPinServerCert(Context ctx, SSLSocket ssl)
            throws IOException {
        String fp = serverCertFp(ssl);
        if (fp == null) {
            throw new IOException("Wireless TLS: server presented no certificate");
        }
        String stored = Prefs.stringSafe(prefs(ctx), PREF_SERVER_FP, "");
        if (stored == null || stored.isEmpty()) {
            prefs(ctx).edit().putString(PREF_SERVER_FP, fp).apply();
            log(ctx, "Wireless TLS: server certificate pinned");
            return;
        }
        if (!stored.equals(fp)) {
            throw new IOException("Wireless TLS: server certificate changed"
                    + " (possible fake adbd or pairing reset);"
                    + " Forget pairing and pair again");
        }
    }

    // ADB public key wire format: 524-byte struct, base64, name, NUL.
    private static byte[] adbPublicKeyBytes(KeyPair kp) throws IOException {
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
        return (b64 + " mirahz@wireless\u0000")
                .getBytes(StandardCharsets.US_ASCII);
    }

    private static void writeLe32(ByteArrayOutputStream bos, int v) {
        bos.write(v & 0xff);
        bos.write((v >> 8) & 0xff);
        bos.write((v >> 16) & 0xff);
        bos.write((v >> 24) & 0xff);
    }

    private static void writeLeWords(ByteArrayOutputStream bos,
            BigInteger v, int words) {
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
            .modPow(P.subtract(BigInteger.ONE)
                    .divide(BigInteger.valueOf(4)), P);

    private static final class Pt {
        final BigInteger x;
        final BigInteger y;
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
        if (!x.multiply(x).mod(P).equals(xx)) x = x.multiply(SQRT_M1).mod(P);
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
        le[31] = (byte) (le[31] & 0x7f);
        BigInteger y = leToBig(le).mod(P);
        return new Pt(recoverX(y, xOdd), y);
    }

    private static byte[] encodePoint(Pt pt) {
        byte[] out = bigToLe(pt.y, 32);
        if (pt.x.testBit(0)) out[31] = (byte) (out[31] | 0x80);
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
            out[i] = (byte) Integer.parseInt(
                    s.substring(i * 2, i * 2 + 2), 16);
        }
        return out;
    }

    // ------------------------------------------------------------ pairing

    private static byte[] hkdfSha256(byte[] ikm, byte[] info, int len)
            throws Exception {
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

    private static byte[] aesGcm(boolean encrypt, byte[] key, long counter,
            byte[] data) throws Exception {
        byte[] nonce = new byte[12];
        for (int i = 0; i < 8; i++) {
            nonce[i] = (byte) ((counter >> (8 * i)) & 0xff);
        }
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

    private static byte[] readPairPacket(InputStream inp, int expectType)
            throws IOException {
        byte[] header = readFully(inp, 6);
        int version = header[0] & 0xff;
        int type = header[1] & 0xff;
        int len = ((header[2] & 0xff) << 24)
                | ((header[3] & 0xff) << 16)
                | ((header[4] & 0xff) << 8)
                | (header[5] & 0xff);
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

    private static byte[] tlsExporter(Context ctx, SSLSocket ssl) throws IOException {
        // Public platform API is android.net.ssl.SSLSockets (API 29+);
        // platform Conscrypt lives under com.android.org.conscrypt.
        // Label keeps the trailing NUL exactly as the protocol defines.
        String[] providers = new String[]{
                "android.net.ssl.SSLSockets",
                "com.android.org.conscrypt.Conscrypt",
                "org.conscrypt.Conscrypt"};
        StringBuilder failures = new StringBuilder();
        for (String provider : providers) {
            try {
                Class<?> cls = Class.forName(provider);
                java.lang.reflect.Method m = cls.getMethod("exportKeyingMaterial",
                        SSLSocket.class, String.class, byte[].class, int.class);
                Object result = m.invoke(null,
                        new Object[]{ssl, "adb-label\u0000", null, 64});
                if (result instanceof byte[] && ((byte[]) result).length == 64) {
                    log(ctx, "Wireless pairing: TLS exporter via " + provider);
                    return (byte[]) result;
                }
                failures.append(provider).append(" returned ")
                        .append(result == null ? "null"
                                : ((byte[]) result).length + " bytes")
                        .append("; ");
            } catch (Throwable t) {
                Throwable cause = t instanceof java.lang.reflect.InvocationTargetException
                        && ((java.lang.reflect.InvocationTargetException) t).getCause() != null
                        ? ((java.lang.reflect.InvocationTargetException) t).getCause() : t;
                failures.append(provider).append(" failed ")
                        .append(cause.getClass().getName()).append(": ")
                        .append(cause.getMessage()).append("; ");
            }
        }
        throw new IOException("TLS exporter unavailable: " + failures);
    }

    /** Pair with this phone's adbd. Returns null on success, error text otherwise. */
    public static String pair(Context ctx, String codeIn, int pairingPort) {
        remember(ctx);
        final long gen = forgetGen.get();
        if (isMainThread()) {
            log(ctx, "Wireless pairing: main-thread call queued"
                    + " in background (ANR guard)");
            runInBackground(2, ctx, null, codeIn, pairingPort);
            return "Pairing in background, please wait";
        }
        try {
            if (codeIn == null || codeIn.trim().length() != 6) {
                return "Enter the 6-digit pairing code";
            }
            String code = codeIn.trim();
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
            SSLSocket ssl;
            try {
                plain.connect(new InetSocketAddress("127.0.0.1", port), 10000);
                ssl = wrapTls(ctx, plain, "127.0.0.1", port);
            } catch (Throwable t) {
                // Bug26: never leak the plain socket FD on failure.
                try { plain.close(); } catch (Throwable ignored) {}
                throw t;
            }
            try {
                byte[] exporter = tlsExporter(ctx, ssl);
                byte[] codeBytes = code.getBytes(StandardCharsets.UTF_8);
                byte[] password = concat(codeBytes, exporter);
                MessageDigest sha512 = MessageDigest.getInstance("SHA-512");
                byte[] passwordHash = sha512.digest(password);
                // BoringSSL sc_reduce reduces the full 64-byte SHA-512
                // hash mod L; first-32-bytes gave a different mask.
                BigInteger w = leToBig(passwordHash).mod(L);
                // Clear low 3 bits by adding multiples of L, so the
                // mask is in the prime-order subgroup.
                if (w.testBit(0)) w = w.add(L);
                if (w.testBit(1)) w = w.add(L.shiftLeft(1));
                if (w.testBit(2)) w = w.add(L.shiftLeft(2));

                byte[] privBytes = new byte[64];
                new SecureRandom().nextBytes(privBytes);
                BigInteger priv = leToBig(privBytes).mod(L).shiftLeft(3);

                Pt myPoint = pointAdd(scalarMult(priv, basePoint()),
                        scalarMult(w, decodePoint(hex(POINT_M))));
                byte[] myMsg = encodePoint(myPoint);

                OutputStream o = ssl.getOutputStream();
                InputStream inpS = ssl.getInputStream();
                writePairPacket(o, 0, myMsg);
                byte[] theirMsg = readPairPacket(inpS, 0);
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
                        transcript.write(i < 4 ? (n >> (8 * i)) & 0xff : 0);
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
                byte[] reply = readPairPacket(inpS, 1);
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
                // Bug21: Forget during pairing cancels it; do not
                // resurrect the pairing state afterwards.
                if (gen != forgetGen.get()) {
                    return "Pairing cancelled";
                }
                // Bug57: pin the server cert only now, after the
                // SPAKE2 code authenticated this exact server.
                String fp = serverCertFp(ssl);
                SharedPreferences.Editor ed = prefs(ctx).edit()
                        .putBoolean(PREF_PAIRED, true)
                        .putString(PREF_LAST_ERR, "");
                if (fp != null) ed.putString(PREF_SERVER_FP, fp);
                ed.apply();
                pairedCache = 1;
                log(ctx, "Wireless pairing: success, device " + guid);
                return null;
            } finally {
                try { ssl.close(); } catch (Throwable ignored) {}
                try { plain.close(); } catch (Throwable ignored) {}
            }
        } catch (Throwable t) {
            String msg = "Pairing failed: " + shortErr(t);
            log(ctx, "Wireless pairing: " + msg);
            return msg;
        }
    }

    private static String shortErr(Throwable t) {
        // Exact step for Diagnostics: class + message + cause chain.
        StringBuilder sb = new StringBuilder();
        Throwable cur = t;
        while (cur != null) {
            if (sb.length() > 0) sb.append(" caused by ");
            sb.append(cur.getClass().getName());
            String m = cur.getMessage();
            if (m != null && !m.isEmpty()) sb.append(": ").append(m);
            cur = cur.getCause() == cur ? null : cur.getCause();
        }
        String m = sb.toString();
        if (m.length() > 400) m = m.substring(0, 400);
        return m;
    }

    // ------------------------------------------------------------ discovery

    private static int discoverPort(Context ctx, String serviceType, int timeoutMs) {
        Object svc = ctx.getSystemService(Context.NSD_SERVICE);
        if (!(svc instanceof NsdManager)) return -1;
        final NsdManager nsd = (NsdManager) svc;
        final CountDownLatch latch = new CountDownLatch(1);
        final int[] foundPort = new int[]{-1};
        WifiManager.MulticastLock lock = null;
        try {
            Object wifiSvc = ctx.getApplicationContext()
                    .getSystemService(Context.WIFI_SERVICE);
            if (wifiSvc instanceof WifiManager) {
                lock = ((WifiManager) wifiSvc).createMulticastLock("mirahz-wireless");
                lock.setReferenceCounted(false);
                lock.acquire();
            }
        } catch (Throwable ignored) {}
        NsdManager.DiscoveryListener listener = new NsdManager.DiscoveryListener() {
            @Override public void onDiscoveryStarted(String type) {}
            @Override public void onDiscoveryStopped(String type) {}
            @Override public void onStartDiscoveryFailed(String type, int error) {
                latch.countDown();
            }
            @Override public void onStopDiscoveryFailed(String type, int error) {}
            @Override public void onServiceLost(NsdServiceInfo info) {}
            @Override public void onServiceFound(NsdServiceInfo info) {
                try {
                    if (info == null) return;
                    nsd.resolveService(info, new NsdManager.ResolveListener() {
                        @Override public void onResolveFailed(
                                NsdServiceInfo i, int error) {}
                        @Override public void onServiceResolved(NsdServiceInfo i) {
                            if (i != null && i.getPort() > 0) {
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
            latch.await(timeoutMs, TimeUnit.MILLISECONDS);
        } catch (Throwable t) {
            log(ctx, "Wireless discovery failed: " + shortErr(t));
        } finally {
            try { nsd.stopServiceDiscovery(listener); } catch (Throwable ignored) {}
            try { if (lock != null && lock.isHeld()) lock.release(); }
            catch (Throwable ignored) {}
        }
        return foundPort[0];
    }

    // ------------------------------------------------------------ ADB connection

    private static final class Msg {
        int command = 0;
        int arg0 = 0;
        int arg1 = 0;
        byte[] data = new byte[0];
    }

    private static void writeMsg(OutputStream o, int command, int arg0, int arg1,
            byte[] data) throws IOException {
        int len = data != null ? data.length : 0;
        int checksum = 0;
        if (data != null) for (byte b : data) checksum += b & 0xff;
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        writeLe32(bos, command);
        writeLe32(bos, arg0);
        writeLe32(bos, arg1);
        writeLe32(bos, len);
        writeLe32(bos, checksum);
        writeLe32(bos, command ^ -1);
        if (data != null) bos.write(data);
        o.write(bos.toByteArray());
        o.flush();
    }

    private static int le32(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8)
                | ((b[off + 2] & 0xff) << 16)
                | ((b[off + 3] & 0xff) << 24);
    }

    private static Msg readMsg(InputStream inpS) throws IOException {
        byte[] header = readFully(inpS, 24);
        Msg m = new Msg();
        m.command = le32(header, 0);
        m.arg0 = le32(header, 4);
        m.arg1 = le32(header, 8);
        int len = le32(header, 12);
        int magic = le32(header, 20);
        if (magic != (m.command ^ -1)) throw new IOException("bad ADB header");
        if (len < 0 || len > 1024 * 1024) {
            throw new IOException("bad ADB size " + len);
        }
        m.data = len > 0 ? readFully(inpS, len) : new byte[0];
        return m;
    }

    private static void closeLocked() {
        connectedFlag = false;
        // Bug26: close streams explicitly so no socket FD leaks.
        try { if (inp != null) inp.close(); } catch (Throwable ignored) {}
        try { if (outp != null) outp.close(); } catch (Throwable ignored) {}
        try { if (socket != null) socket.close(); } catch (Throwable ignored) {}
        socket = null;
        inp = null;
        outp = null;
        connectedPort = 0;
    }

    // Fix198: keepalive + reconnect, only while paired. Pings the
    // loopback socket when idle; on failure reconnects cached port
    // first (no Wi-Fi/mDNS needed), then mDNS, then cached again.
    /** Settings battery switch turned back ON: resume keepalive. */
    public static void refreshKeepAlive(Context ctx) {
        startKeepAlive(ctx);
    }

    private static void startKeepAlive(Context ctx) {
        // Bug6: no keepalive unless paired and Wireless is chosen.
        // Battery switch OFF: never start the guard thread.
        if (!Prefs.battOn(ctx, Prefs.BATT_WIRELESS_KEEPALIVE)) return;
        if (!isPaired(ctx) || !"wireless".equals(Prefs.writer(ctx))) return;
        synchronized (LOCK) {
            Thread existing = keepAliveThread;
            if (existing != null && existing.isAlive()) return;
            Context app = ctx.getApplicationContext();
            Thread t = new Thread(new KeepAliveRunnable(app),
                    "mirahz-wireless-keepalive");
            t.setDaemon(true);
            keepAliveThread = t;
            t.start();
            log(ctx, "Wireless keepalive: persistent connection guard on");
        }
    }

    private static boolean isIdle() {
        return System.currentTimeMillis() - lastActivityMs > 40000;
    }

    // Fix206: echo token in stdout is proof of life; rc=-1 only means
    // the shell_v2 exit frame was not parsed. Retry once on an
    // inconclusive reply; exceptions propagate as real loss.
    private static boolean keepAlivePingLocked206(Context app) throws Exception {
        for (int attempt = 0; attempt < 2; attempt++) {
            InnerShellResult r = shellLocked(app, "echo mirahz-keepalive");
            if (r.stdout.contains("mirahz-keepalive")) return true;
        }
        return false;
    }

    private static void keepAliveTick(Context app) {
        final long gen = forgetGen.get();
        DEADLINE_MS.set(System.currentTimeMillis() + 15_000L);
        try {
        synchronized (LOCK) {
            // Bug6/21: recheck inside LOCK — Forget or a writer /
            // service change since the runnable's check wins.
            if (gen != forgetGen.get() || !isPaired(app)
                    || !"wireless".equals(Prefs.writer(app))
                    || !Prefs.serviceOn(app)
                    || !Prefs.battOn(app, Prefs.BATT_WIRELESS_KEEPALIVE)) {
                return;
            }
            try {
                Socket s = socket;
                if (s == null || s.isClosed()) {
                    connectLocked(app, 12_000L, false, gen);
                    log(app, "Wireless keepalive: reconnected"
                            + " (plain-first if opted in, no Wi-Fi"
                            + " needed)");
                } else if (isIdle()) {
                    if (!keepAlivePingLocked206(app)) {
                        throw new IOException("keepalive ping failed after"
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
                    connectLocked(app, 12_000L, false, gen);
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
        } finally {
            DEADLINE_MS.remove();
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
            PendingIntent pending = PendingIntent.getActivity(ctx, 198, intent,
                    PendingIntent.FLAG_UPDATE_CURRENT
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
        byte[] prefix = bytes(0x30, 0x21, 0x30, 0x09, 0x06, 0x05, 0x2b,
                0x0e, 0x03, 0x02, 0x1a, 0x05, 0x00, 0x04, 0x14);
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

    public static boolean hasSecureSettings(Context ctx) {
        try {
            return ctx.checkSelfPermission(
                    "android.permission.WRITE_SECURE_SETTINGS")
                    == PackageManager.PERMISSION_GRANTED;
        } catch (Throwable t) { return false; }
    }

    private static void sleepQuiet(long msIn) {
        long ms = msIn;
        try {
            Thread.sleep(ms);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            ms = 0;
        }
        if (ms == Long.MIN_VALUE) Log.i(TAG, "sleep");
    }

    private static int globalInt(Context ctx, String key) {
        try {
            return Settings.Global.getInt(ctx.getContentResolver(), key, -1);
        } catch (Throwable t) { return -1; }
    }

    // Fix200: one-time grant through an already-authorized Shizuku
    // shell, for phones where a wireless connect never succeeded.
    // Throttled, fully logged, never throws.
    private static boolean tryGrantViaShizuku(Context ctx) {
        if (hasSecureSettings(ctx)) return true;
        long now = System.currentTimeMillis();
        if (now - lastShizukuGrantTryMs < 60000) {
            log(ctx, "Wireless auto-enable: Shizuku grant try"
                    + " throttled (ran under 60s ago)");
            return false;
        }
        lastShizukuGrantTryMs = now;
        if (!ShizukuShell.ready(ctx)) {
            log(ctx, "Wireless auto-enable: Shizuku not"
                    + " authorized, one-time grant unavailable"
                    + " through Shizuku");
            return false;
        }
        ShellResult r = ShizukuShell.shell(ctx,
                "pm grant com.rrs.dravion"
                + " android.permission.WRITE_SECURE_SETTINGS");
        int rc = r != null ? r.rc : -99;
        boolean granted = hasSecureSettings(ctx);
        secureGrantDone = granted;
        log(ctx, "Wireless auto-enable: pm grant via Shizuku"
                + " WRITE_SECURE_SETTINGS rc=" + rc
                + " granted=" + granted
                + (granted ? ", auto re-enable armed"
                        : ", will retry on next connect"));
        return granted;
    }

    // Fix199: write the Global keys that ask Android to start
    // Wireless debugging. Only when WRITE_SECURE_SETTINGS is held.
    // AdbService may still require Wi-Fi; caller waits and retries.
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
            android.content.ContentResolver resolver = ctx.getContentResolver();
            // Fix200: on later rounds toggle 0 -> 1; a stale 1 while
            // adbd is dead may not re-trigger AdbService.
            if (round > 1) {
                Settings.Global.putInt(resolver, "adb_wifi_enabled", 0);
                sleepQuiet(700);
            }
            boolean wifi = Settings.Global.putInt(resolver, "adb_wifi_enabled", 1);
            boolean adb = Settings.Global.putInt(resolver, "adb_enabled", 1);
            boolean dev = Settings.Global.putInt(resolver,
                    "development_settings_enabled", 1);
            int readback = Settings.Global.getInt(resolver,
                    "adb_wifi_enabled", -1);
            if (round <= 1) {
                log(ctx, "Wireless auto-enable: round " + round
                        + " wrote adb_wifi_enabled=1 (" + wifi + ")"
                        + " adb_enabled=1 (" + adb + ")"
                        + " development_settings_enabled=1 (" + dev + ")"
                        + " readback adb_wifi_enabled=" + readback
                        + "; waiting for adbd (Wi-Fi may still be"
                        + " needed for first start)");
            }
            return true;
        } catch (Throwable t) {
            log(ctx, "Wireless auto-enable: write failed round "
                    + round + " (" + shortErr(t) + ")");
            return false;
        }
    }

    // After a successful connect, ask the wireless shell to grant
    // WRITE_SECURE_SETTINGS (one-time). Caller holds LOCK; never
    // throws. Bug20: a grant failure must not kill a working
    // connection or retry on every connect — attempts are throttled
    // and the socket is only dropped if a ping proves it desynced.
    // Bug6: adb_wifi_enabled/adb_enabled are only forced back to 1
    // when auto-enable is allowed (chosen Wireless + service ON, or
    // explicit user Test/pair).
    private static void grantSecureSettingsLocked(Context ctx, boolean allowAutoEnable) {
        try {
            if (secureGrantDone) return;
            if (hasSecureSettings(ctx)) {
                secureGrantDone = true;
                log(ctx, "Wireless auto-enable:"
                        + " WRITE_SECURE_SETTINGS already granted,"
                        + " auto re-enable armed");
                return;
            }
            long now = System.currentTimeMillis();
            if (now - grantLastTryMs < 600_000L) return; // retry in 10 min
            grantLastTryMs = now;
            String command = "pm grant com.rrs.dravion"
                    + " android.permission.WRITE_SECURE_SETTINGS";
            if (allowAutoEnable) {
                command += "; [ \"$(settings get global"
                        + " adb_wifi_enabled)\" = \"1\" ]"
                        + " || settings put global adb_wifi_enabled 1"
                        + "; [ \"$(settings get global"
                        + " adb_enabled)\" = \"1\" ]"
                        + " || settings put global adb_enabled 1";
            }
            InnerShellResult r = shellLocked(ctx, command);
            boolean granted = hasSecureSettings(ctx);
            secureGrantDone = granted;
            log(ctx, "Wireless auto-enable: pm grant"
                    + " WRITE_SECURE_SETTINGS rc=" + r.rc
                    + " granted=" + granted
                    + (!r.stderr.trim().isEmpty()
                            ? " err=" + r.stderr.trim() : "")
                    + (granted ? ", auto re-enable armed"
                            : ", connection kept, will retry later"));
        } catch (Throwable t) {
            // Bug20: verify the stream before dropping a working
            // connection. Only a failed ping means desync.
            boolean alive = false;
            try {
                InnerShellResult ping = shellLocked(ctx, "echo mirahz-grant-check");
                alive = ping.stdout.contains("mirahz-grant-check");
            } catch (Throwable ignored) {}
            if (!alive) closeLocked();
            log(ctx, "Wireless auto-enable: grant failed ("
                    + shortErr(t) + "), connection "
                    + (alive ? "kept (ping ok)" : "closed (ping failed)")
                    + ", will retry later");
        }
    }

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

    // Fix203: run one fixed command through an authorized Shizuku
    // shell. Returns exit code, or -99 when Shizuku is unavailable.
    private static int runViaShizuku(Context ctx, String command) {
        if (!ShizukuShell.ready(ctx)) return -99;
        ShellResult r = ShizukuShell.shell(ctx, command);
        if (r == null) return -99;
        return r.rc;
    }

    // Plain ADB 5555 is internal default ON (user order, buttons
    // removed): it is what makes Wireless work with Wi-Fi off.
    // Forget pairing still tries to clear port 5555 itself.
    public static boolean plainAdbOptIn(Context ctx) {
        return true;
    }

    /** Kept for API compatibility; there is no user toggle any more. */
    public static boolean togglePlainAdbOptIn(Context ctx) {
        log(ctx, "Wireless plain-ADB: internal default ON"
                + " (no toggle; Forget pairing clears port 5555)");
        return true;
    }

    public static void forcePlainNext() { forcePlainNext = true; }

    private static boolean shouldLogFailure(String err) {
        if (err == null || !err.contains("backing off")) return true;
        if (lastBackoffLogMs == lastConnectFailMs) return false;
        lastBackoffLogMs = lastConnectFailMs;
        return true;
    }

    private static boolean plainRecentlyOk205(Context ctx) {
        return lastPlainOkMs > 0
                && System.currentTimeMillis() - lastPlainOkMs < 600000;
    }

    // Plain-first: direct 127.0.0.1:5555 connect first (works Wi-Fi
    // on or off); the Shizuku setprop restart runs only after a
    // direct failure, throttled 60s, and only when the connect
    // budget allows it (Bug2: apply lane never waits on it).
    private static boolean tryPlainAdb5555(Context ctx, boolean allowAutoEnable) {
        long now = System.currentTimeMillis();
        boolean forced = forcePlainNext;
        forcePlainNext = false;
        if (!forced && now - lastPlainFailMs < 15000) return false;
        quietConnectLog = true;
        try {
            openConnection(ctx, 5555, allowAutoEnable);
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
        }
        if (!allowAutoEnable) {
            // 0.11.7: direct 5555 connect above is fine, but the Shizuku
            // setprop/ctl.restart adbd re-enable must NOT bypass a user
            // who turned Wireless debugging off. Only when auto-enable
            // is allowed (writer=Wireless chosen + Service ON, or an
            // explicit user setup/test/pair tap).
            lastPlainFailMs = System.currentTimeMillis();
            return false;
        }
        if (!forced && now - lastPlainAdbTryMs < 60000) {
            lastPlainFailMs = System.currentTimeMillis();
            return false;
        }
        if (remainingMs() < 4_000L) {
            // Short apply budget: skip the adbd restart round here;
            // keepalive/Test (long budget) will do it.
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
        sleepBounded(2000);
        quietConnectLog = true;
        try {
            openConnection(ctx, 5555, allowAutoEnable);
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

    // Reconnect backoff, 30s doubling to 5min. A user-tapped
    // Test forces one attempt.
    private static boolean connectBackoffActive() {
        if (forceAutoEnableNext) return false;
        if (lastConnectFailMs == 0L) return false;
        long window = 30000L << Math.min(connectFailStreak, 4);
        if (window > 300000L) window = 300000L;
        return System.currentTimeMillis() - lastConnectFailMs < window;
    }

    /**
     * Bounded connect (Bug2). budgetMs caps the whole attempt:
     * apply lane 6s, keepalive 12s, user Test 30s. Steps check the
     * deadline and skip mDNS/auto-enable rounds when it runs out,
     * so a dead adbd can never block writes for minutes. Caller
     * holds LOCK. gen is the Forget generation (Bug21).
     */
    private static void connectLocked(Context ctx, long budgetMs,
                                      boolean userInitiated, long gen)
            throws Exception {
        if (gen != forgetGen.get() || !isPaired(ctx)) {
            throw new IOException("Wireless not paired");
        }
        Socket s = socket;
        if (s != null && s.isConnected() && !s.isClosed()) return;
        boolean allowAutoEnable = autoEnableAllowed(ctx, userInitiated);
        Long previousDeadline = DEADLINE_MS.get();
        DEADLINE_MS.set(System.currentTimeMillis() + budgetMs);
        try {
            connectLockedInner(ctx, allowAutoEnable, gen);
        } finally {
            if (previousDeadline == null) DEADLINE_MS.remove();
            else DEADLINE_MS.set(previousDeadline);
        }
        if (gen != forgetGen.get()) {
            closeLocked();
            throw new IOException("Wireless pairing forgotten during connect");
        }
    }

    private static void connectLockedInner(Context ctx, boolean allowAutoEnable,
                                           long gen) throws Exception {
        // Plain-first: plain 5555 before TLS cached port, mDNS,
        // auto-enable rounds and the TLS backoff gate.
        if (tryPlainAdb5555(ctx, allowAutoEnable)) return;
        checkDeadline("plain 5555");
        if (connectBackoffActive()) {
            throw new IOException("Wireless reconnect backing off"
                    + " after repeated adbd failures; rate writes"
                    + " use Modify/Shizuku fallback meanwhile");
        }
        closeLocked();
        int cached = Prefs.intSafe(prefs(ctx), PREF_PORT, 0);
        Exception last = null;
        boolean grant = hasSecureSettings(ctx);
        log(ctx, "Wireless connect: state paired=" + isPaired(ctx)
                + " cachedPort=" + cached + " grant=" + grant
                + " adb_wifi_enabled=" + globalInt(ctx, "adb_wifi_enabled")
                + " adb_enabled=" + globalInt(ctx, "adb_enabled")
                + " autoEnableAllowed=" + allowAutoEnable);
        // Bug6: grant/auto-enable writes only when allowed.
        if (!grant && allowAutoEnable) grant = tryGrantViaShizuku(ctx);
        boolean autoEnable = allowAutoEnable && writeAutoEnableKeys(ctx, 1);
        if (autoEnable) sleepBounded(1500);
        if (cached > 0) {
            checkDeadline("cached TLS port");
            try {
                openConnection(ctx, cached, allowAutoEnable);
                return;
            } catch (Exception e) {
                last = e;
                closeLocked();
                log(ctx, "Wireless connect: saved port " + cached
                        + " failed (" + shortErr(e) + "), searching");
            }
        }
        // mDNS only learns the port; we always dial 127.0.0.1 (Bug57).
        int port = remainingMs() > 1_500L
                ? discoverPort(ctx, "_adb-tls-connect._tcp", boundedTimeout(3000))
                : -1;
        int retryPort = port > 0 ? port : cached;
        if (port > 0 && port != cached) {
            checkDeadline("discovered TLS port");
            try {
                openConnection(ctx, port, allowAutoEnable);
                return;
            } catch (Exception e) {
                last = e;
                closeLocked();
                log(ctx, "Wireless connect: discovered port " + port
                        + " failed (" + shortErr(e) + ")");
            }
        }
        // mDNS needs Wi-Fi; retry cached port last, never erase.
        if (cached > 0 && remainingMs() > 800L) {
            try {
                openConnection(ctx, cached, allowAutoEnable);
                return;
            } catch (Exception e) {
                last = e;
                closeLocked();
            }
        }
        // Auto re-enable rounds: rewrite keys, wait, then cached
        // port and mDNS rediscovery (restarted adbd listens on a new
        // random port). Throttled once per 30s, budget permitting.
        if (autoEnable && plainRecentlyOk205(ctx)) {
            log(ctx, "Wireless plain-first: TLS auto-enable"
                    + " rounds skipped (plain 5555 worked"
                    + " recently)");
        } else if (autoEnable && remainingMs() > 6_000L) {
            if (autoEnableLoopDue()) {
                for (int round = 2; round <= 3; round++) {
                    checkDeadline("auto-enable round " + round);
                    writeAutoEnableKeys(ctx, round);
                    sleepBounded(2500);
                    int[] candidates = new int[]{retryPort, cached,
                            remainingMs() > 1_500L
                                    ? discoverPort(ctx, "_adb-tls-connect._tcp",
                                            boundedTimeout(4000))
                                    : -1};
                    for (int cand : candidates) {
                        if (cand <= 0) continue;
                        try {
                            openConnection(ctx, cand, allowAutoEnable);
                            log(ctx, "Wireless auto-enable: adbd"
                                    + " back on round " + round
                                    + " port " + cand);
                            return;
                        } catch (Exception e) {
                            last = e;
                            closeLocked();
                        }
                    }
                }
            }
        }
        lastConnectFailMs = System.currentTimeMillis();
        if (connectFailStreak < 10) connectFailStreak++;
        log(ctx, "Wireless connect: failed, backing off (streak "
                + connectFailStreak + "); rate writes fall back"
                + " to Modify/Shizuku meanwhile"
                + (last != null ? " last=" + shortErr(last) : ""));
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

    private static void openConnection(Context ctx, int port,
                                       boolean allowAutoEnable) throws Exception {
        if (!quietConnectLog) log(ctx, "Wireless connect: 127.0.0.1:" + port);
        Socket plain = new Socket();
        SSLSocket ssl = null;
        boolean ok = false;
        try {
            plain.setTcpNoDelay(true);
            try { plain.setKeepAlive(true); } catch (Throwable ignored) {}
            plain.connect(new InetSocketAddress("127.0.0.1", port),
                    boundedTimeout(2500));
            plain.setSoTimeout(boundedTimeout(10000));
            InputStream pin = plain.getInputStream();
            OutputStream pout = plain.getOutputStream();
            byte[] banner = "host::features=shell_v2,cmd\u0000"
                    .getBytes(StandardCharsets.UTF_8);
            writeMsg(pout, A_CNXN, 0x01000001, 256 * 1024, banner);
            Msg reply = readMsg(pin);
            KeyPair kp = loadOrCreateKey(ctx);
            if (reply.command == A_STLS) {
                writeMsg(pout, A_STLS, reply.arg0, 0, null);
                ssl = wrapTls(ctx, plain, "127.0.0.1", port);
                // Bug57: refuse a different server certificate.
                verifyOrPinServerCert(ctx, ssl);
                socket = ssl;
                inp = ssl.getInputStream();
                outp = ssl.getOutputStream();
                Msg cnxn = readMsg(inp);
                if (cnxn.command != A_CNXN) {
                    throw new IOException("expected CNXN after TLS, got "
                            + Integer.toHexString(cnxn.command)
                            + " (pairing may be revoked)");
                }
            } else if (reply.command == A_AUTH && reply.arg0 == AUTH_TOKEN) {
                // Legacy plain ADB (e.g. tcpip 5555). Sign, then offer key.
                writeMsg(pout, A_AUTH, AUTH_SIGNATURE, 0, signToken(kp, reply.data));
                Msg second = readMsg(pin);
                if (second.command == A_AUTH) {
                    writeMsg(pout, A_AUTH, AUTH_RSAPUBLICKEY, 0,
                            adbPublicKeyBytes(kp));
                    second = readMsg(pin);
                }
                if (second.command != A_CNXN) {
                    throw new IOException("ADB auth refused");
                }
                socket = plain;
                inp = pin;
                outp = pout;
            } else if (reply.command == A_CNXN) {
                // Unauthenticated adbd (ro.adb.secure=0) or a fake
                // loopback server: plain 5555 has no server identity
                // to verify (Bug57 limit, logged honestly).
                log(ctx, "Wireless plain: server accepted without auth"
                        + " on port " + port + " (no server identity"
                        + " check possible on plain ADB)");
                socket = plain;
                inp = pin;
                outp = pout;
            } else {
                throw new IOException("unexpected ADB reply "
                        + Integer.toHexString(reply.command));
            }
            connectedPort = port;
            lastActivityMs = System.currentTimeMillis();
            try { if (socket != null) socket.setSoTimeout(0); }
            catch (Throwable ignored) {}
            SharedPreferences.Editor ed = prefs(ctx).edit()
                    .putLong(PREF_LAST_OK, System.currentTimeMillis())
                    .putString(PREF_LAST_ERR, "");
            if (port != 5555) ed.putInt(PREF_PORT, port);
            ed.apply();
            log(ctx, "Wireless connect: connected (persistent, port " + port + ")");
            connectedFlag = true;
            lastConnectFailMs = 0;
            connectFailStreak = 0;
            ok = true;
        } finally {
            if (!ok) {
                // Bug26: close every FD this attempt opened.
                if (socket == plain || socket == ssl) {
                    socket = null;
                    inp = null;
                    outp = null;
                    connectedFlag = false;
                }
                try { if (ssl != null) ssl.close(); } catch (Throwable ignored) {}
                try { plain.close(); } catch (Throwable ignored) {}
            }
        }
        grantSecureSettingsLocked(ctx, allowAutoEnable);
        startKeepAlive(ctx);
    }

    private static final class InnerShellResult {
        int rc = -1;
        String stdout = "";
        String stderr = "";
    }

    private static InnerShellResult shellLocked(Context ctx, String command)
            throws Exception {
        OutputStream o = outp;
        if (o == null) throw new IOException("wireless not connected");
        InputStream i = inp;
        if (i == null) throw new IOException("wireless not connected");
        try {
            if (socket != null) {
                long r = remainingMs();
                int timeout = r == Long.MAX_VALUE ? 15000
                        : (int) Math.max(2000L, Math.min(15000L, r + 1000L));
                socket.setSoTimeout(timeout);
            }
        } catch (Throwable ignored) {}
        try {
            int localId = nextLocalId++;
            if (nextLocalId > 1000000) nextLocalId = 1;
            byte[] dest = ("shell,v2,raw:" + command + "\u0000")
                    .getBytes(StandardCharsets.UTF_8);
            writeMsg(o, A_OPEN, localId, 0, dest);
            int remoteId = 0;
            ByteArrayOutputStream stdout = new ByteArrayOutputStream();
            ByteArrayOutputStream stderr = new ByteArrayOutputStream();
            ByteArrayOutputStream pending = new ByteArrayOutputStream();
            InnerShellResult result = new InnerShellResult();
            boolean plainFallback = false;
            boolean closed = false;
            int guard = 0;
            while (guard++ < 2000) {
                Msg m = readMsg(i);
                // Bug26 stream desync: frames for another stream
                // (arg1 != our localId) must not end or corrupt
                // this command. Ack/close them with their own ids
                // and keep reading ours.
                if (m.arg1 != 0 && m.arg1 != localId) {
                    if (m.command == A_WRTE) {
                        try { writeMsg(o, A_OKAY, m.arg1, m.arg0, null); }
                        catch (Throwable ignored) {}
                    } else if (m.command == A_CLSE) {
                        try { writeMsg(o, A_CLSE, m.arg1, m.arg0, null); }
                        catch (Throwable ignored) {}
                    }
                    continue;
                }
                if (m.command == A_OKAY) {
                    remoteId = m.arg0;
                } else if (m.command == A_WRTE) {
                    remoteId = m.arg0;
                    writeMsg(o, A_OKAY, localId, remoteId, null);
                    pending.write(m.data);
                    // shell_v2 frames: id(1) + length(4 LE) + payload
                    byte[] buf = pending.toByteArray();
                    int off = 0;
                    while (buf.length - off >= 5) {
                        int id = buf[off] & 0xff;
                        int len = le32(buf, off + 1);
                        if (len < 0 || len > 1024 * 1024) {
                            plainFallback = true;
                            break;
                        }
                        if (buf.length - off - 5 < len) break;
                        if (id == 1) {
                            // 0.11.7: cap stdout like Shizuku (1MB).
                            if (stdout.size() < 1_048_576) {
                                stdout.write(buf, off + 5,
                                        Math.min(len, 1_048_576 - stdout.size()));
                            }
                        } else if (id == 2) {
                            if (stderr.size() < 1_048_576) {
                                stderr.write(buf, off + 5,
                                        Math.min(len, 1_048_576 - stderr.size()));
                            }
                        } else if (id == 3 && len >= 1) {
                            result.rc = buf[off + 5] & 0xff;
                        }
                        off += 5 + len;
                    }
                    pending.reset();
                    if (!plainFallback && off < buf.length) {
                        pending.write(buf, off, buf.length - off);
                    }
                    if (plainFallback && stdout.size() < 1_048_576) {
                        stdout.write(m.data, 0, Math.min(m.data.length,
                                1_048_576 - stdout.size()));
                    }
                } else if (m.command == A_CLSE) {
                    try { writeMsg(o, A_CLSE, localId, m.arg0, null); }
                    catch (Throwable ignored) {}
                    closed = true;
                    break;
                }
            }
            if (!closed) {
                throw new IOException("wireless shell stream desync:"
                        + " no CLSE for localId " + localId);
            }
            if (result.rc < 0 && !plainFallback) {
                // shell_v2 always sends an exit frame; missing =
                // desync, never report it as success (Bug1/26).
                throw new IOException("wireless shell stream desync:"
                        + " no exit frame");
            }
            if (result.rc < 0) {
                // 0.11.7: malformed/plain-fallback frame with no exit
                // frame is unknown, never forced rc=0 success.
                result.rc = -1;
            }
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
            log(ctx, "Rate writer: wireless commands queued in"
                    + " background (ANR guard)");
            runInBackground(0, ctx, commands, null, 0);
            return 0;
        }
        final long gen = forgetGen.get();
        synchronized (LOCK) {
            for (int attempt = 0; attempt < 2; attempt++) {
                try {
                    connectLocked(ctx, 20_000L, false, gen);
                    int rc = 0;
                    for (String command : commands) {
                        if (command.isEmpty()) continue;
                        InnerShellResult r = shellLocked(ctx, command);
                        log(ctx, "Rate writer: wireless shell rc=" + r.rc
                                + " cmd=" + command
                                + (!r.stderr.isEmpty()
                                        ? " err=" + r.stderr.trim() : ""));
                        if (r.rc != 0) rc = r.rc;
                    }
                    prefs(ctx).edit()
                            .putLong(PREF_LAST_OK, System.currentTimeMillis())
                            .putString(PREF_LAST_ERR, "").apply();
                    return rc;
                } catch (Throwable t) {
                    closeLocked();
                    lastError = shortErr(t);
                    log(ctx, "Rate writer: wireless failed attempt "
                            + (attempt + 1) + ": " + lastError);
                    if (attempt == 1) {
                        prefs(ctx).edit().putString(PREF_LAST_ERR, lastError).apply();
                        return -1;
                    }
                }
            }
            return -1;
        }
    }

    /**
     * Contract shell: background thread only, null when not paired,
     * on the main thread, or when the connect/shell failed (exact
     * reason logged) so callers fall back to Modify/Shizuku.
     */
    public static ShellResult shell(Context c, String cmd) {
        return shell(c, cmd, 20_000L);
    }

    /**
     * Bounded-budget shell (Bug2): the connect attempt inside gets
     * at most budgetMs, so the rate apply lane (6s) and Service OFF
     * never block for minutes on a dead adbd.
     */
    public static ShellResult shell(Context c, String cmd, long budgetMs) {
        remember(c);
        if (!isPaired(c)) {
            log(c, "Wireless shell: not paired, cmd=" + cmd);
            return null;
        }
        if (isMainThread()) {
            long now = System.currentTimeMillis();
            if (now - lastMainRefusalLogMs > 60_000) {
                lastMainRefusalLogMs = now;
                log(c, "Wireless shell: main-thread call refused"
                        + " (ANR guard), connecting in background, cmd=" + cmd);
            }
            connectAsync(c, null, false); // main-thread refusal is NOT a user tap
            return null;
        }
        final long gen = forgetGen.get();
        long deadline = System.currentTimeMillis() + budgetMs;
        Long previousDeadline = DEADLINE_MS.get();
        DEADLINE_MS.set(deadline);
        try {
        synchronized (LOCK) {
            for (int attempt = 0; attempt < 2; attempt++) {
                try {
                    long budgetLeft = deadline - System.currentTimeMillis();
                    if (budgetLeft <= 0) {
                        throw new IOException("Wireless shell budget exceeded");
                    }
                    connectLocked(c, budgetLeft, false, gen);
                    InnerShellResult r = shellLocked(c, cmd);
                    // Bug17: identical shell calls log once per 30s.
                    String logKey = r.rc + "|" + cmd;
                    long nowMs = System.currentTimeMillis();
                    if (!logKey.equals(lastShellLogKey)
                            || nowMs - lastShellLogMs > 30_000L) {
                        lastShellLogKey = logKey;
                        lastShellLogMs = nowMs;
                        log(c, "Wireless shell rc=" + r.rc + " cmd=" + cmd
                                + (!r.stderr.trim().isEmpty()
                                        ? " err=" + r.stderr.trim() : ""));
                    }
                    prefs(c).edit()
                            .putLong(PREF_LAST_OK, System.currentTimeMillis())
                            .putString(PREF_LAST_ERR, "").apply();
                    return new ShellResult(r.rc, r.stdout, r.stderr);
                } catch (Throwable t) {
                    closeLocked();
                    lastError = shortErr(t);
                    if (shouldLogFailure(lastError)) {
                        log(c, "Wireless shell failed: " + lastError);
                    }
                    prefs(c).edit().putString(PREF_LAST_ERR, lastError).apply();
                    if (gen != forgetGen.get()) return null;
                }
            }
            return null;
        }
        } finally {
            if (previousDeadline == null) DEADLINE_MS.remove();
            else DEADLINE_MS.set(previousDeadline);
        }
    }

    /** captureShizukuOnly-compatible: "rc\nstdout\nstderr" or null. */
    public static String capture(String command) {
        return capture(command, false);
    }

    private static String capture(String command, boolean userInitiated) {
        Context ctx = appCtx();
        if (ctx == null || command == null || !isPaired(ctx)) return null;
        if (isMainThread()) {
            log(ctx, "Wireless shell: main-thread capture refused"
                    + " (ANR guard), background caller required");
            return null;
        }
        final long gen = forgetGen.get();
        synchronized (LOCK) {
            for (int attempt = 0; attempt < 2; attempt++) {
                try {
                    connectLocked(ctx, userInitiated ? 30_000L : 20_000L,
                            userInitiated, gen);
                    InnerShellResult r = shellLocked(ctx, command);
                    log(ctx, "Wireless shell rc=" + r.rc + " cmd=" + command);
                    return r.rc + "\n" + r.stdout + "\n" + r.stderr;
                } catch (Throwable t) {
                    closeLocked();
                    lastError = shortErr(t);
                    if (shouldLogFailure(lastError)) {
                        log(ctx, "Wireless shell failed: " + lastError);
                    }
                    prefs(ctx).edit().putString(PREF_LAST_ERR, lastError).apply();
                }
            }
            return "-1\n\n" + lastError;
        }
    }

    /**
     * Contract: connect in background (plain-first, cached TLS port,
     * mDNS, auto-enable rounds, keepalive). Runnable runs on main.
     */
    public static void connectAsync(Context c, Runnable cb) {
        connectAsync(c, cb == null ? null
                : (ConnectCallback) (ok, msg) -> cb.run(), false);
    }

    /** User explicitly tapped to set up / select Wireless. */
    public static void connectAsyncUser(Context c) {
        connectAsync(c, null, true);
    }

    /** Callback (ok, message) is invoked on the main thread. */
    public static void connectAsync(Context c, ConnectCallback cb) {
        connectAsync(c, cb, false);
    }

    public static void connectAsync(Context c, ConnectCallback cb,
                                    boolean userInitiated) {
        remember(c);
        final Context app = c.getApplicationContext();
        new Thread(() -> {
            boolean ok = false;
            String msg;
            if (!isPaired(app)) {
                msg = "Not paired yet";
            } else {
                final long gen = forgetGen.get();
                synchronized (LOCK) {
                    try {
                        connectLocked(app, 20_000L, userInitiated, gen);
                        ok = connectedFlag;
                        msg = ok ? "Connected. Wireless writer is working"
                                : "Could not connect: " + lastError;
                    } catch (Throwable t) {
                        closeLocked();
                        lastError = shortErr(t);
                        msg = "Could not connect: " + lastError;
                        if (shouldLogFailure(lastError)) {
                            log(app, "Wireless connectAsync failed: " + lastError);
                        }
                    }
                }
            }
            final boolean okFinal = ok;
            final String msgFinal = msg;
            new Handler(Looper.getMainLooper()).post(() -> {
                if (cb != null) cb.onResult(okFinal, msgFinal);
            });
        }, "mirahz-wireless-connect").start();
    }

    public static String testConnection(Context ctx) {
        remember(ctx);
        if (isMainThread()) {
            log(ctx, "Wireless test: main-thread call queued in"
                    + " background (ANR guard)");
            runInBackground(1, ctx, null, null, 0);
            return "Testing in background, please wait";
        }
        if (!isPaired(ctx)) return "Not paired yet";
        forceAutoEnableNext = true;
        forcePlainNext = true;
        String result = capture("echo mirahz-wireless-ok", true);
        if (result != null && result.contains("mirahz-wireless-ok")) {
            return "Connected. Wireless writer is working"
                    + (hasSecureSettings(ctx) ? ". Auto re-enable armed"
                            : ". One-time auto re-enable permission"
                                    + " not granted yet");
        }
        return "Could not connect: "
                + (!lastError.isEmpty() ? lastError
                        : "check Wireless debugging is on");
    }

    /**
     * Forget pairing on this app. Honest: also tries to clear plain
     * ADB 5555 via Shizuku and logs whether that actually worked;
     * the phone-side paired-devices entry is the user's to remove.
     */
    public static void forget(Context ctx) {
        remember(ctx);
        // Bug21: invalidate queued connect/pair work FIRST, from any
        // thread, so nothing queued before Forget can resurrect the
        // pairing after it.
        forgetGen.incrementAndGet();
        pairingPendingUntil = 0L;
        lastAutoCodeHash = "";
        pairedCache = 0;
        connectedFlag = false;
        if (isMainThread()) {
            log(ctx, "Wireless: forget queued in background"
                    + " (ANR guard)");
            runInBackground(3, ctx, null, null, 0);
            return;
        }
        // All state clearing inside LOCK: a queued connect either
        // finished before this (and gets closed here) or rechecks
        // the generation inside LOCK afterwards and aborts.
        synchronized (LOCK) {
            closeLocked();
            try { keyFile(ctx).delete(); } catch (Throwable ignored) {}
            try { pubFile(ctx).delete(); } catch (Throwable ignored) {}
            try { certFile(ctx).delete(); } catch (Throwable ignored) {}
            prefs(ctx).edit().putBoolean(PREF_PAIRED, false)
                    .putInt(PREF_PORT, 0).putString(PREF_LAST_ERR, "")
                    .putString(PREF_SERVER_FP, "")
                    .putBoolean("dr_wireless_plain5555_optin", false)
                    .commit();
            pairedCache = 0;
            secureGrantDone = false;
            grantLastTryMs = 0L;
            lastConnectFailMs = 0;
            connectFailStreak = 0;
            lastPlainAdbTryMs = 0;
            lastPlainOkMs = 0;
            lastPlainFailMs = 0;
        }
        int rc = runViaShizuku(ctx,
                "setprop service.adb.tcp.port -1"
                + "; setprop ctl.restart adbd");
        log(ctx, rc == 0 ? "Wireless: pairing forgotten on this"
                + " app (plain-ADB 5555 cleared rc=0)"
            : "Wireless: pairing forgotten on this app, but"
                + " plain-ADB 5555 could NOT be cleared (rc=" + rc
                + "). It may still be open on the local network;"
                + " keep Shizuku running and authorized and tap"
                + " Forget again, or restart the phone.");
    }

    // ------------------------------------------------------------ auto code capture
    // Privacy rules: only after the user taps easy pairing (consent),
    // only for 3 minutes, only on the system Settings package, only
    // extracts a 6-digit pairing code and IP:port from a screen that
    // mentions pairing. Code/screen text never logged or stored.
    // Manual code entry always remains available.

    private static volatile long pairingPendingUntil = 0L;
    private static volatile boolean autoPairRunning = false;
    private static volatile String lastAutoCodeHash = "";

    public static void startEasyPairing(Context ctx) {
        remember(ctx);
        pairingPendingUntil = System.currentTimeMillis() + 3L * 60 * 1000;
        log(ctx, "Wireless pairing: easy pairing started by user "
                + "(auto code capture armed for 3 minutes, Settings only)");
        showPairingNotification(ctx,
                "Open Wireless debugging, tap Pair device with pairing code. "
                        + "MiraHz will read the code from that screen, or "
                        + "type it here.");
        openDeveloperSettings(ctx);
    }

    private static boolean pairingPending() {
        return System.currentTimeMillis() <= pairingPendingUntil;
    }

    /**
     * Bug24: Accessibility checks this BEFORE traversing the
     * Settings screen, so screen text is only ever read inside the
     * user-started 3-minute easy-pairing window.
     */
    public static boolean pairingWindowActive() {
        return pairingPending();
    }

    /** Accessibility service hook (full event form). */
    public static void onAccessibilityEvent(Context ctx,
            AccessibilityEvent event) {
        try {
            if (event == null || !pairingPending() || autoPairRunning) return;
            CharSequence pkgCs = event.getPackageName();
            if (pkgCs == null) return;
            String pkg = pkgCs.toString();
            if (!"com.android.settings".equals(pkg)) return;
            if (!(ctx instanceof android.accessibilityservice.AccessibilityService)) {
                return;
            }
            android.accessibilityservice.AccessibilityService service =
                    (android.accessibilityservice.AccessibilityService) ctx;
            AccessibilityNodeInfo root = service.getRootInActiveWindow();
            if (root == null) return;
            StringBuilder sb = new StringBuilder();
            collectText(root, sb, 0);
            try { root.recycle(); } catch (Throwable ignored) {}
            handleCapturedText(ctx, pkg, sb.toString());
        } catch (Throwable t) {
            Log.w(TAG, "auto capture failed", t);
        }
    }

    /** Contract auto-capture hook: texts collected by the service. */
    public static void onAccessibilityText(Context ctx, String pkg,
            List<String> texts) {
        try {
            if (!"com.android.settings".equals(pkg)) return;
            StringBuilder sb = new StringBuilder();
            for (String text : texts) {
                if (sb.length() > 0) sb.append('\n');
                sb.append(text);
            }
            handleCapturedText(ctx, pkg, sb.toString());
        } catch (Throwable t) {
            Log.w(TAG, "auto capture failed", t);
        }
    }

    /** Contract form without context; uses the remembered app context. */
    public static void onAccessibilityText(String pkg, List<String> texts) {
        Context ctx = appCtx();
        if (ctx == null) return;
        onAccessibilityText(ctx, pkg, texts);
    }

    private static void handleCapturedText(Context ctx, String pkg, String text) {
        if (!pairingPending() || autoPairRunning) return;
        if (!"com.android.settings".equals(pkg)) return;
        String lower = text.toLowerCase(Locale.US);
        if (!lower.contains("pair")) return;
        int port = 0;
        Matcher ipMatcher = Pattern
                .compile("(\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}):(\\d{4,5})")
                .matcher(text);
        if (ipMatcher.find()) {
            try {
                String g = ipMatcher.group(2);
                port = g != null ? Integer.parseInt(g) : 0;
            } catch (Throwable ignored) {}
        }
        Matcher codeMatcher = Pattern
                .compile("(?<!\\d)(\\d{6})(?!\\d)").matcher(text);
        String code = null;
        while (codeMatcher.find()) {
            String candidate = codeMatcher.group(1);
            if (candidate == null) continue;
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
        new Thread(() -> {
            String error = pair(app, pairCode, pairPort);
            autoPairRunning = false;
            if (error == null) {
                showResultNotification(app,
                        "Wireless paired. MiraHz can now write rates "
                                + "without Shizuku.");
                toast(app, "Wireless paired");
                new Thread(() -> testConnection(app)).start();
            } else {
                showPairingNotification(app,
                        "Auto pairing failed: " + error
                                + " Type the code here to retry.");
                toast(app, error);
            }
        }).start();
    }

    private static void collectText(AccessibilityNodeInfo node,
            StringBuilder sb, int depth) {
        if (node == null || depth > 12 || sb.length() > 8000) return;
        CharSequence text = node.getText();
        if (text != null) sb.append(text).append('\n');
        CharSequence desc = node.getContentDescription();
        if (desc != null) sb.append(desc).append('\n');
        for (int i = 0; i < node.getChildCount(); i++) {
            AccessibilityNodeInfo child = node.getChild(i);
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
        Object svc = ctx.getSystemService(Context.NOTIFICATION_SERVICE);
        NotificationManager nm = svc instanceof NotificationManager
                ? (NotificationManager) svc : null;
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
            PendingIntent pending = PendingIntent.getBroadcast(ctx, 191, intent,
                    PendingIntent.FLAG_UPDATE_CURRENT
                            | PendingIntent.FLAG_MUTABLE);
            Notification.Action action = new Notification.Action.Builder(
                    Icon.createWithResource(ctx,
                            android.R.drawable.stat_sys_data_bluetooth),
                    "Enter code", pending)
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

    /** Notification RemoteInput code entry (manifest receiver). */
    public static class PairReceiver extends BroadcastReceiver {
        @Override public void onReceive(Context ctx, Intent intent) {
            try {
                Bundle results = RemoteInput.getResultsFromIntent(intent);
                CharSequence codeCs = results != null
                        ? results.getCharSequence("pairing_code") : null;
                if (codeCs == null) return;
                String code = codeCs.toString().replaceAll("[^0-9]", "");
                final Context app = ctx.getApplicationContext();
                remember(app);
                if (code.length() != 6) {
                    showPairingNotification(app,
                            "Code must be 6 digits. Type the code here.");
                    return;
                }
                log(app, "Wireless pairing: code received from "
                        + "notification (code not logged)");
                showResultNotification(app, "Pairing, please wait");
                new Thread(() -> {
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
                }).start();
            } catch (Throwable t) {
                Log.w(TAG, "pair receiver failed", t);
            }
        }
    }

    private static void toast(Context ctx, String text) {
        new Handler(Looper.getMainLooper()).post(() ->
                Toast.makeText(ctx, text, Toast.LENGTH_LONG).show());
    }

    public static void openDeveloperSettings(Context ctx) {
        remember(ctx);
        try {
            Intent intent = new Intent(
                    Settings.ACTION_APPLICATION_DEVELOPMENT_SETTINGS);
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

    public static void bindSettings(Activity activity, View root) {
        remember(activity);
        if (!isMainThread()) {
            new Handler(Looper.getMainLooper()).post(
                    new BackgroundRunnable(5, activity, null, null, 0, root));
            return;
        }
        try {
            int rowId = activity.getResources().getIdentifier(
                    "dr_wireless_row", "id", activity.getPackageName());
            if (rowId == 0) return;
            View row = root.findViewById(rowId);
            if (row == null) return;
            row.setOnClickListener(v -> { com.rrs.dravion.ui.UiKit.vibrate(activity); showDialog(activity); });
            refreshSettings(activity);
        } catch (Throwable t) {
            Log.w(TAG, "bindSettings failed", t);
        }
    }

    public static void refreshSettings(Activity activity) {
        if (!isMainThread()) {
            new Handler(Looper.getMainLooper()).post(
                    new BackgroundRunnable(4, activity, null, null, 0, null));
            return;
        }
        if (!activityAlive(activity)) return;
        try {
            int subId = activity.getResources().getIdentifier(
                    "dr_wireless_sub", "id", activity.getPackageName());
            int valueId = activity.getResources().getIdentifier(
                    "dr_wireless_value", "id", activity.getPackageName());
            if (subId != 0) {
                TextView sub = activity.findViewById(subId);
                if (sub != null) sub.setText(statusText(activity));
            }
            if (valueId != 0) {
                TextView value = activity.findViewById(valueId);
                if (value != null) {
                    value.setText(isPaired(activity) ? "On" : "Off");
                }
            }
        } catch (Throwable ignored) {}
    }

    // Themed colours via UiKit.palette (contract), so Light/Dark/
    // AMOLED and the chosen accent match the rest of the app:
    // {bg,card,cardInner,sage,text,muted,primary,onPrimary,outline,dock,sheet}
    private static int[] palette(Context ctx) {
        try {
            int[] p = UiKit.palette(ctx);
            if (p != null && p.length >= 11) return p;
        } catch (Throwable ignored) {}
        boolean dark = false;
        try { dark = UiKit.isDark(ctx); } catch (Throwable ignored) {}
        return dark
                ? new int[]{0xFF12160E, 0xFF1C2116, 0xFF2E3826, 0xFF2E3826,
                        0xFFE9EFE0, 0xFFBCC7AD, 0xFFABFF19, 0xFF171C11,
                        0xFF3A4230, 0xFF1C2116, 0xFF1C2116}
                : new int[]{0xFFF3F5EC, 0xFFE7EDDB, 0xFFEFF3E1, 0xFFDDE8CE,
                        0xFF171C11, 0xFF5F6656, 0xFF4F6430, 0xFFFFFFFF,
                        0xFFC4CCB6, 0xFFE9EBE0, 0xFFE7EDDB};
    }

    private static int dp(Context ctx, int value) {
        return (int) (value * ctx.getResources().getDisplayMetrics().density
                + 0.5f);
    }

    private static int textColor(Context ctx) { return palette(ctx)[4]; }
    private static int mutedColor(Context ctx) { return palette(ctx)[5]; }

    private static GradientDrawable rounded(Context ctx, int fill, int stroke) {
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.RECTANGLE);
        d.setCornerRadius(dp(ctx, 24));
        d.setColor(fill);
        if (stroke != 0) d.setStroke(dp(ctx, 1), stroke);
        return d;
    }

    /** App-style bottom sheet: full width, bottom gravity, sheet surface. */
    private static AlertDialog showBottomDialog(Context ctx,
            AlertDialog.Builder builder) {
        AlertDialog dialog = builder.create();
        dialog.setOnCancelListener(d -> UiKit.vibrate(ctx));
        dialog.show();
        try {
            Window window = dialog.getWindow();
            if (window != null) {
                window.setGravity(Gravity.BOTTOM);
                window.setLayout(WindowManager.LayoutParams.MATCH_PARENT,
                        WindowManager.LayoutParams.WRAP_CONTENT);
                GradientDrawable bg = new GradientDrawable();
                bg.setShape(GradientDrawable.RECTANGLE);
                float r = dp(ctx, 28);
                bg.setCornerRadii(new float[]{r, r, r, r, 0f, 0f, 0f, 0f});
                bg.setColor(palette(ctx)[10]);
                window.setBackgroundDrawable(bg);
                // 0.12.14: dialog window votes like the activity.
                com.rrs.dravion.WindowRate.applyToWindow(ctx, window);
            }
        } catch (Throwable t) {
            Log.w(TAG, "bottom sheet style failed", t);
        }
        return dialog;
    }

    private static boolean accessibilityEnabled(Context ctx) {
        try {
            if (Settings.Secure.getInt(ctx.getContentResolver(),
                    Settings.Secure.ACCESSIBILITY_ENABLED, 0) != 1) {
                return false;
            }
            String services = Settings.Secure.getString(ctx.getContentResolver(),
                    Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES);
            if (services == null) return false;
            for (String s : services.split(":")) {
                if (s.startsWith(ctx.getPackageName() + "/")) return true;
            }
            return false;
        } catch (Throwable t) { return false; }
    }

    private static TextView label(Context ctx, String text, float size,
            boolean bold) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(size);
        tv.setTextColor(bold ? textColor(ctx) : mutedColor(ctx));
        tv.setLineSpacing(0f, 1.15f);
        tv.setTypeface(UiKit.miraTypeface(ctx, bold));
        return tv;
    }

    private static Button button(Context ctx, String text, boolean primary) {
        Button b = new Button(ctx);
        b.setText(text);
        b.setAllCaps(false);
        b.setTextSize(15f);
        b.setMinHeight(dp(ctx, 52));
        b.setGravity(Gravity.CENTER);
        b.setStateListAnimator(null);
        int[] pal = palette(ctx);
        if (primary) {
            b.setTextColor(pal[7]);
            b.setBackground(rounded(ctx, pal[6], 0));
        } else {
            b.setTextColor(textColor(ctx));
            b.setBackground(rounded(ctx, pal[3], pal[8]));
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
        e.setTextSize(15f);
        e.setTextColor(textColor(ctx));
        e.setHintTextColor(mutedColor(ctx));
        e.setMinHeight(dp(ctx, 52));
        int pad = dp(ctx, 16);
        e.setPadding(pad, dp(ctx, 8), pad, dp(ctx, 8));
        int[] pal = palette(ctx);
        e.setBackground(rounded(ctx, pal[2], pal[8]));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(ctx, 10);
        e.setLayoutParams(lp);
        // Tap buzz without consuming the touch: focus/cursor still work.
        e.setOnTouchListener((v, event) -> {
            if (event.getAction() == android.view.MotionEvent.ACTION_UP) {
                UiKit.vibrate(ctx);
            }
            return false;
        });
        return e;
    }

    // Start easy pairing permission guide. Notification code entry
    // works without Accessibility; auto capture needs it. Ask short,
    // guide to the exact screen, keep the notification armed either way.
    private static void startEasyPairingFromUi(Activity activity,
            AlertDialog dialog, TextView status) {
        Context ctx = activity;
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
            if (!accessibilityEnabled(ctx)) {
                // No Accessibility: notification code entry armed on
                // top, then straight to Developer options.
                pairingPendingUntil =
                        System.currentTimeMillis() + 3L * 60 * 1000;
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

    /** Contract entry: setup bottom sheet. */
    public static void showSetup(Activity activity) { showDialog(activity); }

    public static void showDialog(final Activity activity) {
        remember(activity);
        if (!isMainThread()) {
            new Handler(Looper.getMainLooper()).post(
                    new BackgroundRunnable(6, activity, null, null, 0, null));
            return;
        }
        if (!activityAlive(activity)) return;
        try {
            final Context ctx = activity;
            LinearLayout layout = new LinearLayout(ctx);
            layout.setOrientation(LinearLayout.VERTICAL);
            int pad = dp(ctx, 20);
            layout.setPadding(pad, pad, pad, pad);

            layout.addView(label(ctx, "Wireless debugging", 20f, true));
            final TextView status = label(ctx, statusText(ctx), 14f, true);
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
                    14f, false));

            Button easy = button(ctx, "Start easy pairing", true);
            layout.addView(easy);
            Button devButton = button(ctx, "Open developer settings", false);
            layout.addView(devButton);
            // Fix206: Start-without-Wi-Fi + Plain ADB buttons removed
            // (user order); both internal default ON.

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
            final AlertDialog dialog = showBottomDialog(ctx,
                    new AlertDialog.Builder(ctx)
                            .setView(scroll)
                            .setNegativeButton("Close", null));
            try {
                Button close = dialog.getButton(DialogInterface.BUTTON_NEGATIVE);
                if (close != null) {
                    close.setAllCaps(false);
                    close.setTextColor(palette(ctx)[6]);
                    close.setOnClickListener(v -> {
                        UiKit.vibrate(ctx);
                        dialog.dismiss();
                    });
                }
            } catch (Throwable ignored) {}

            easy.setOnClickListener(v -> {
                    com.rrs.dravion.ui.UiKit.vibrate(ctx);
                    startEasyPairingFromUi(activity, dialog, status);
            });
            devButton.setOnClickListener(new DevSettingsClick(ctx, dialog));
            pairButton.setOnClickListener(v -> {
                com.rrs.dravion.ui.UiKit.vibrate(ctx);
                final String code = codeInput.getText().toString().trim();
                int port = 0;
                try {
                    port = Integer.parseInt(
                            portInput.getText().toString().trim());
                } catch (Throwable ignored) {}
                final int pairPort = port;
                status.setText("Pairing, please wait");
                new Thread(() -> {
                    String error = pair(ctx, code, pairPort);
                    activity.runOnUiThread(() -> {
                        if (!activityAlive(activity)) return;
                        status.setText(error != null ? error
                                : "Paired. Testing connection");
                        refreshSettings(activity);
                    });
                    if (error == null) {
                        String test = testConnection(ctx);
                        activity.runOnUiThread(() -> {
                            if (!activityAlive(activity)) return;
                            status.setText(test);
                            refreshSettings(activity);
                        });
                    }
                }).start();
            });
            testButton.setOnClickListener(v -> {
                com.rrs.dravion.ui.UiKit.vibrate(ctx);
                status.setText("Testing, please wait");
                new Thread(() -> {
                    String test = testConnection(ctx);
                    activity.runOnUiThread(() -> {
                        if (!activityAlive(activity)) return;
                        status.setText(test);
                        refreshSettings(activity);
                    });
                }).start();
            });
            forgetButton.setOnClickListener(v -> {
                com.rrs.dravion.ui.UiKit.vibrate(ctx);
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
            });
            dialog.setOnDismissListener(d -> refreshSettings(activity));
        } catch (Throwable t) {
            Log.w(TAG, "showDialog failed", t);
            toast(activity, "Could not open Wireless debugging setup");
        }
    }
}
