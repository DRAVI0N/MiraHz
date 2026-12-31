package com.rrs.dravion.compose

import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalLifecycleOwner
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.role
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import com.rrs.dravion.Engine
import com.rrs.dravion.EventLog
import com.rrs.dravion.Prefs
import com.rrs.dravion.R
import com.rrs.dravion.shizuku.ShizukuShell
import com.rrs.dravion.ui.UiKit
import com.rrs.dravion.wireless.DravionWireless
import kotlinx.coroutines.delay

private fun ddNotificationsOn(c: Context): Boolean {
    val nm = c.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
    val runtime = if (Build.VERSION.SDK_INT >= 33)
        c.checkSelfPermission(android.Manifest.permission.POST_NOTIFICATIONS) ==
            PackageManager.PERMISSION_GRANTED
    else true
    return nm.areNotificationsEnabled() && runtime
}

/** 0.12.0 per-brand setup guidance (all Android phones). */
private fun ddBrand(c: Context): String =
    (Build.MANUFACTURER + " " + Build.BRAND).lowercase(java.util.Locale.US)

private fun ddAccessibilityHint(c: Context): String {
    val b = ddBrand(c)
    val restricted = if (Build.VERSION.SDK_INT >= 33)
        " If the switch is greyed out (restricted settings), open " +
            "Settings > Apps > MiraHz > menu (top right) > " +
            "\"Allow restricted settings\", then come back."
    else ""
    val brand = when {
        b.contains("xiaomi") || b.contains("redmi") || b.contains("poco") ->
            "On HyperOS/MIUI also allow Autostart for MiraHz and set " +
                "Battery saver to No restrictions, or the service is " +
                "killed in the background."
        b.contains("samsung") ->
            "On Samsung also set MiraHz battery to Unrestricted and " +
                "remove it from Sleeping apps, or monitoring stops."
        b.contains("vivo") || b.contains("iqoo") ->
            "On Vivo/iQOO also allow background running / high " +
                "background power use for MiraHz."
        b.contains("huawei") || b.contains("honor") ->
            "On Huawei/Honor also set MiraHz launch to Manage " +
                "manually with Auto-launch, Secondary launch and " +
                "Run in background all on."
        b.contains("oppo") || b.contains("oneplus") || b.contains("realme") ->
            "After a reboot, ColorOS may turn this off. If monitoring " +
                "stops, turn MiraHz back on here and allow " +
                "auto-launch/background activity in App battery " +
                "management."
        else ->
            "If monitoring stops after a reboot, turn MiraHz back on " +
                "here and allow unrestricted battery for MiraHz."
    }
    return brand + restricted
}

private fun ddBatteryHint(c: Context): String {
    val b = ddBrand(c)
    return when {
        b.contains("xiaomi") || b.contains("redmi") || b.contains("poco") ->
            "On HyperOS/MIUI also allow Autostart and lock MiraHz in " +
                "Recents so it is not cleared."
        b.contains("samsung") ->
            "On Samsung also remove MiraHz from Sleeping / Deep " +
                "sleeping apps in Device care battery settings."
        b.contains("vivo") || b.contains("iqoo") ->
            "On Vivo/iQOO also allow high background power use."
        b.contains("huawei") || b.contains("honor") ->
            "On Huawei/Honor also allow MiraHz in launch management."
        b.contains("oppo") || b.contains("oneplus") || b.contains("realme") ->
            "On ColorOS, also allow background activity and " +
                "auto-launch in App battery management."
        else ->
            "Unrestricted battery keeps monitoring alive on every brand."
    }
}

private fun ddBatteryUnrestricted(c: Context): Boolean {
    val pm = c.getSystemService(Context.POWER_SERVICE) as PowerManager
    return pm.isIgnoringBatteryOptimizations(c.packageName)
}

@Composable
fun PermissionsScreen(onBack: (() -> Unit)? = null,
                      bottomContentPadding: Dp = 96.dp,
                      topContentPadding: Dp = 18.dp) {
    val c = LocalContext.current
    val activity = c.ddActivity()
    var tick by remember { mutableIntStateOf(0) }
    val pal = ddRememberPalette(tick)
    var sheet by rememberSaveable { mutableStateOf<String?>(null) }
    var shizukuPendingAt by remember { mutableStateOf(0L) }

    // Refresh on resume (returning from system settings) + light poll for
    // Wireless/Shizuku state changes while the page is open.
    val lifecycleOwner = LocalLifecycleOwner.current
    // Battery audit (Chowkidar BUG-2): the 2s status poll runs
    // only while RESUMED, never in the background.
    var resumed by remember {
        mutableStateOf(lifecycleOwner.lifecycle.currentState
            .isAtLeast(Lifecycle.State.RESUMED))
    }
    DisposableEffect(lifecycleOwner) {
        val observer = LifecycleEventObserver { _, event ->
            when (event) {
                Lifecycle.Event.ON_RESUME -> { resumed = true; tick++ }
                Lifecycle.Event.ON_PAUSE -> resumed = false
                else -> { }
            }
        }
        lifecycleOwner.lifecycle.addObserver(observer)
        onDispose { lifecycleOwner.lifecycle.removeObserver(observer) }
    }
    val screenUpdates = Prefs.battOn(c, Prefs.BATT_SCREEN_UPDATES)
    LaunchedEffect(resumed, screenUpdates) {
        while (resumed && screenUpdates) { delay(2000); tick++ }
    }

    fun openIntent(intent: Intent, failMsg: String) {
        try { c.startActivity(intent) } catch (e: Exception) {
            EventLog.log(c, "E", "Permissions",
                "$failMsg ${e.javaClass.simpleName} ${e.message}")
            UiKit.pill(c, failMsg)
        }
    }
    val detectionReady = ddAccessibilityOn(c) || ddUsageGranted(c)
    val writerReady = Settings.System.canWrite(c) ||
        DravionWireless.isConnected() || ShizukuShell.ready(c)

    @Composable
    fun permCard(iconRes: Int, title: String, desc: String, hint: String?,
                 ready: Boolean, readyText: String = "Granted",
                 missingText: String = "Not granted", buttonText: String,
                 selectLabel: String? = null, selected: Boolean = false,
                 onSelect: (() -> Unit)? = null, onClick: () -> Unit) {
        Column(Modifier.fillMaxWidth().padding(bottom = 12.dp)
            .shadow(pal.glowDp.dp, RoundedCornerShape(28.dp), ambientColor = pal.accentReadable, spotColor = pal.accentReadable)
            .clip(RoundedCornerShape(28.dp)).background(pal.card)
            .miraClickable { onClick() }.padding(18.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                DdIconTile(iconRes, title, pal)
                Column(Modifier.weight(1f).padding(start = 14.dp)) {
                    Text(title, color = pal.text, fontSize = 17.sp,
                        fontWeight = FontWeight.Bold)
                    Text(if (ready) "✓ $readyText" else missingText,
                        color = if (ready) pal.accentReadable else ddAmberColor(pal),
                        fontSize = 13.sp, fontWeight = FontWeight.Bold,
                        modifier = Modifier.padding(top = 2.dp))
                }
            }
            Text(desc, color = pal.muted, fontSize = 14.sp,
                modifier = Modifier.padding(top = 12.dp))
            if (hint != null) Text(hint, color = pal.muted, fontSize = 13.sp,
                modifier = Modifier.padding(top = 8.dp))
            Row(Modifier.fillMaxWidth().padding(top = 14.dp),
                verticalAlignment = Alignment.CenterVertically) {
                Box(Modifier.weight(1f).heightIn(min = 52.dp)
                    .clip(RoundedCornerShape(999.dp)).background(pal.accentC)
                    .miraClickable { onClick() }.padding(vertical = 14.dp),
                    contentAlignment = Alignment.Center) {
                    Text(buttonText, color = pal.onAccent, fontSize = 15.sp,
                        fontWeight = FontWeight.Bold, textAlign = TextAlign.Center)
                }
                if (onSelect != null) {
                    Spacer(Modifier.padding(horizontal = 5.dp))
                    Box(Modifier.weight(1f).heightIn(min = 52.dp)
                        .clip(RoundedCornerShape(999.dp))
                        .background(if (selected) pal.sage else pal.cardInner)
                        .semantics { this.selected = selected; role = Role.RadioButton }
                        .miraClickable { onSelect() }.padding(vertical = 14.dp),
                        contentAlignment = Alignment.Center) {
                        Text(if (selected) "✓ Selected" else (selectLabel ?: "Select"),
                            color = pal.text, fontSize = 15.sp,
                            fontWeight = FontWeight.Bold, textAlign = TextAlign.Center)
                    }
                }
            }
        }
    }

    @Composable
    fun sectionHeader(label: String, chooseSheet: String?) {
        Row(Modifier.fillMaxWidth().padding(top = 22.dp, bottom = 10.dp),
            verticalAlignment = Alignment.CenterVertically) {
            Text(label, color = pal.muted, fontSize = 13.sp,
                fontWeight = FontWeight.Bold, modifier = Modifier.weight(1f)
                    .padding(start = 4.dp))
            if (chooseSheet != null) {
                Box(Modifier.heightIn(min = 48.dp)
                    .clip(RoundedCornerShape(999.dp)).background(pal.card)
                    .miraClickable { sheet = chooseSheet }
                    .padding(horizontal = 18.dp, vertical = 12.dp),
                    contentAlignment = Alignment.Center) {
                    Text("Choose", color = pal.accentReadable, fontSize = 14.sp,
                        fontWeight = FontWeight.Bold)
                }
            }
        }
    }

    fun selectDetection(which: String) {
        if (!ddDetectionReady(c, which)) {
            EventLog.log(c, "I", "WriterChoice",
                "Detection engine not switched: ${ddDetectionLabel(which)} " +
                    "permission needed, popup to Permissions page")
            sheet = "need:${ddDetectionLabel(which)}"
            return
        }
        Prefs.ui(c).edit().putString("dr_active_engine", which).apply()
        Engine.refresh(c)
        if (Prefs.boolSafe(c, "dr_service_on", true)) Engine.startMonitor(c)
        tick++
        EventLog.log(c, "I", "WriterChoice",
            "Detection engine selected: ${ddDetectionLabel(which)}")
        UiKit.pill(c, "Active engine: ${ddDetectionLabel(which)}")
    }
    fun selectWriter(which: String) {
        if (!ddWriterReadyWhich(c, which)) {
            EventLog.log(c, "I", "WriterChoice",
                "Writing engine not switched: ${ddWriterLabel(which)} " +
                    "permission needed, popup to Permissions page")
            sheet = "need:${ddWriterLabel(which)}"
            return
        }
        Prefs.ui(c).edit().putString("dr_writer_engine", which).apply()
        tick++
        EventLog.log(c, "I", "WriterChoice",
            "Writing engine selected: ${ddWriterLabel(which)}")
        UiKit.pill(c, "Writing engine: ${ddWriterLabel(which)}")
        if (which == "wireless") {
            try { DravionWireless.connectAsyncUser(c) } catch (_: Exception) {}
        }
        Engine.refresh(c)
    }

    fun shizukuClick() {
        when {
            ShizukuShell.ready(c) -> {
                UiKit.pill(c, "Shizuku access is already granted."); tick++
            }
            !ShizukuShell.isRunning() -> {
                EventLog.log(c, "W", "Permissions",
                    "Shizuku grant tap: not running, opening Shizuku")
                if (ShizukuShell.openManager(c))
                    UiKit.pill(c, "Start Shizuku, then come back and tap Grant")
                else UiKit.pill(c, "Shizuku app not found - install/start Shizuku first")
                tick++
            }
            System.currentTimeMillis() - shizukuPendingAt < 3000 &&
                shizukuPendingAt != 0L -> {
                UiKit.pill(c, "Approve MiraHz in Shizuku")
            }
            activity == null -> UiKit.pill(c, "Could not open Shizuku grant")
            else -> {
                shizukuPendingAt = System.currentTimeMillis()
                UiKit.pill(c, "Approve MiraHz in Shizuku")
                try { ShizukuShell.request(activity) } catch (e: Exception) {
                    EventLog.log(c, "E", "Permissions",
                        "shizuku request failed ${e.message}")
                    shizukuPendingAt = 0L
                    sheet = "shizukuFix"
                }
            }
        }
    }
    // Shizuku's "adb limited" dialog may send no result; poll, then guide.
    LaunchedEffect(shizukuPendingAt) {
        if (shizukuPendingAt == 0L) return@LaunchedEffect
        val started = shizukuPendingAt
        while (System.currentTimeMillis() - started < 180_000) {
            delay(2000)
            if (ShizukuShell.ready(c)) {
                shizukuPendingAt = 0L; tick++
                UiKit.pill(c, "Shizuku permission granted")
                return@LaunchedEffect
            }
            val focused = activity?.hasWindowFocus() ?: true
            if (focused && System.currentTimeMillis() - started >= 6000) {
                shizukuPendingAt = 0L; tick++
                sheet = "shizukuFix"
                return@LaunchedEffect
            }
        }
        shizukuPendingAt = 0L
    }

    Column(Modifier.fillMaxSize().background(pal.bg).statusBarsPadding()
        .verticalScroll(rememberScrollState())
        .padding(horizontal = 16.dp)) {
        Spacer(Modifier.height(topContentPadding))
        Text("Permissions", color = pal.text, fontSize = 26.sp,
            fontWeight = FontWeight.Bold)
        Text("Detection engine (one is enough): Accessibility or Usage Access. " +
            "Writing engine: Modify system settings is the main rate writer - " +
            "no Shizuku needed. Wireless debugging and Shizuku are optional backups.",
            color = pal.muted, fontSize = 14.sp,
            modifier = Modifier.padding(top = 6.dp))

        sectionHeader("Detection engine", "detection")
        permCard(
            R.drawable.dr_ic_accessibility, "MiraHz Accessibility",
            "Detection only (optional): instant app detection, no polling, " +
                "no monitor notification. Does not write rates. MiraHz receives " +
                "the foreground app/window name. Only when you start easy " +
                "wireless pairing, it reads the pairing code from the Wireless " +
                "debugging screen for 3 minutes; the code and screen text are " +
                "never stored or logged. Select Accessibility as the Active " +
                "Engine in Settings after turning this on.",
            ddAccessibilityHint(c),
            ddAccessibilityOn(c), buttonText = "Open Accessibility settings",
            selected = ddDetectionChoice(c) == "accessibility",
            onSelect = { selectDetection("accessibility") }
        ) {
            openIntent(Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS),
                "Could not open Accessibility settings")
        }
        permCard(
            R.drawable.dr_ic_usage, "Usage Access",
            "Detection only: sees which app is in front (polling). Does not " +
                "write rates - Modify system settings does that.",
            null, ddUsageGranted(c), buttonText = "Open Usage Access settings",
            selected = ddDetectionChoice(c) == "usage",
            onSelect = { selectDetection("usage") }
        ) {
            openIntent(Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS),
                "Could not open Usage Access settings")
        }

        sectionHeader("Writing engine", "writing")
        permCard(
            R.drawable.dr_ic_tune, "Modify system settings",
            "Main rate writer. With this on, MiraHz writes the refresh rate " +
                "directly - no Shizuku needed. Shizuku and Wireless debugging " +
                "below are optional backups.",
            null, Settings.System.canWrite(c),
            buttonText = "Open Modify system settings",
            selected = ddWriterChoice(c) == "modify",
            onSelect = { selectWriter("modify") }
        ) {
            openIntent(Intent(Settings.ACTION_MANAGE_WRITE_SETTINGS,
                Uri.parse("package:${c.packageName}")),
                "Could not open Modify system settings. Open Settings > Apps > " +
                    "MiraHz > Modify system settings.")
        }
        val wirelessReady = DravionWireless.isConnected()
        val wirelessPaired = try { DravionWireless.isPaired(c) } catch (_: Exception) { false }
        permCard(
            R.drawable.dr_ic_wifi, "Wireless debugging",
            "Optional backup writer: writes rates through this phone's local " +
                "ADB shell after one-time pairing. No Shizuku, no computer. " +
                "Tap Set up to pair or test the connection.",
            null, wirelessReady, readyText = "Connected",
            missingText = if (wirelessPaired) "Paired - tap Set up to connect"
                else "Not paired",
            buttonText = if (wirelessReady) "Test connection" else "Set up",
            selected = ddWriterChoice(c) == "wireless",
            onSelect = { selectWriter("wireless") }
        ) {
            if (activity != null) {
                try { DravionWireless.showSetup(activity) } catch (e: Exception) {
                    EventLog.log(c, "E", "Permissions",
                        "wireless setup failed ${e.message}")
                    UiKit.pill(c, "Could not open Wireless debugging setup")
                }
            } else UiKit.pill(c, "Could not open Wireless debugging setup")
        }
        permCard(
            R.drawable.dr_ic_terminal, "Shizuku access",
            "Optional backup writer: shell access for rate changes and extras " +
                "like Animation Scale. Not needed if Modify system settings is on.",
            null, ShizukuShell.ready(c),
            missingText = "Not granted - start Shizuku first",
            buttonText = if (ShizukuShell.ready(c)) "Granted" else "Grant",
            selected = ddWriterChoice(c) == "shizuku",
            onSelect = { selectWriter("shizuku") }
        ) { shizukuClick() }

        sectionHeader("More", null)
        permCard(
            R.drawable.dr_ic_build, "Setup",
            "Write access lets MiraHz apply refresh rates.",
            null, detectionReady && writerReady,
            readyText = "Ready", missingText = "Not configured",
            buttonText = "Grant"
        ) {
            when {
                detectionReady && writerReady ->
                    UiKit.pill(c, "Setup is already ready.")
                !detectionReady -> {
                    UiKit.pill(c, "Grant Usage Access or turn on MiraHz " +
                        "Accessibility for detection (one is enough)")
                    openIntent(Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS),
                        "Could not open Accessibility settings")
                }
                else -> {
                    UiKit.pill(c, "Turn on Modify system settings to write " +
                        "rates without Shizuku")
                    openIntent(Intent(Settings.ACTION_MANAGE_WRITE_SETTINGS,
                        Uri.parse("package:${c.packageName}")),
                        "Could not open Modify system settings")
                }
            }
        }
        permCard(
            R.drawable.dr_ic_notifications, "Notifications",
            "Allow MiraHz to show its monitoring notification. Required for either engine.",
            null, ddNotificationsOn(c), buttonText = "Grant"
        ) {
            // One action per tap (bug 43): runtime permission dialog OR
            // notification settings, never both stacked together.
            Prefs.ui(c).edit().putBoolean("dr_notification_prompted", true).apply()
            if (Build.VERSION.SDK_INT >= 33 && activity != null &&
                c.checkSelfPermission(android.Manifest.permission.POST_NOTIFICATIONS) !=
                PackageManager.PERMISSION_GRANTED) {
                try {
                    activity.requestPermissions(
                        arrayOf(android.Manifest.permission.POST_NOTIFICATIONS), 7201)
                } catch (e: Exception) {
                    EventLog.log(c, "E", "Permissions",
                        "notification permission request failed ${e.message}")
                    UiKit.pill(c, "Could not request notification permission")
                }
            } else {
                openIntent(Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                    .putExtra(Settings.EXTRA_APP_PACKAGE, c.packageName),
                    "Could not open notification settings")
            }
        }
        permCard(
            R.drawable.dr_ic_battery_charging, "Battery unrestricted",
            "Allow background monitoring without battery optimization restrictions.",
            ddBatteryHint(c),
            ddBatteryUnrestricted(c), readyText = "Unrestricted",
            buttonText = "Grant"
        ) {
            if (ddBatteryUnrestricted(c)) {
                UiKit.pill(c, "Battery already unrestricted"); tick++
            } else {
                openIntent(Intent(
                    Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS,
                    Uri.parse("package:${c.packageName}")),
                    "Could not open battery exemption settings")
            }
        }

        Box(Modifier.fillMaxWidth().padding(top = 10.dp).heightIn(min = 60.dp)
            .clip(RoundedCornerShape(999.dp)).background(pal.accentC)
            .miraClickable {
                tick++
                when {
                    !detectionReady -> UiKit.pill(c,
                        "Grant Usage Access or turn on MiraHz Accessibility for " +
                            "detection (one is enough), plus a rate writer: Modify " +
                            "system settings (main, no Shizuku needed) or optional " +
                            "Shizuku/Wireless debugging.")
                    !writerReady -> UiKit.pill(c,
                        "Turn on Modify system settings to write rates without " +
                            "Shizuku, or use optional Shizuku/Wireless debugging as backup.")
                    else -> {
                        Prefs.ui(c).edit().putBoolean("dr_perm_page_seen", true).apply()
                        Engine.startMonitor(c); Engine.refresh(c)
                        UiKit.pill(c, "Permissions ready")
                        val host = activity?.javaClass?.name ?: ""
                        if (onBack != null) {
                            // Embedded in the main tabs: Continue goes to
                            // the App List, it is never a dead button (43).
                            onBack()
                        } else if (host.endsWith("TabActivity")) {
                            // No callback wired: open App List tab by intent.
                            try {
                                c.startActivity(Intent()
                                    .setClassName(c, "com.rrs.dravion.views.TabActivity")
                                    .putExtra("tab", 0)
                                    .addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP or
                                        Intent.FLAG_ACTIVITY_SINGLE_TOP))
                            } catch (e: Exception) {
                                EventLog.log(c, "E", "Permissions",
                                    "continue failed ${e.message}")
                                UiKit.pill(c, "Permissions ready")
                            }
                        } else {
                            try {
                                c.startActivity(Intent()
                                    .setClassName(c, "com.rrs.dravion.views.TabActivity")
                                    .addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP or
                                        Intent.FLAG_ACTIVITY_SINGLE_TOP))
                            } catch (e: Exception) {
                                EventLog.log(c, "E", "Permissions",
                                    "continue failed ${e.message}")
                            }
                            activity?.finish()
                        }
                    }
                }
            }.padding(vertical = 18.dp), contentAlignment = Alignment.Center) {
            Text("Continue", color = pal.onAccent, fontSize = 17.sp,
                fontWeight = FontWeight.Bold)
        }
        // 132dp in the tab host so Continue clears the
        // floating dock (0.12.12); 96dp standalone.
        Spacer(Modifier.height(bottomContentPadding))
        if (tick < 0) Text("")
    }

    when {
        sheet == "detection" -> EngineChoiceSheet(true,
            onDismiss = { sheet = null },
            onOpenPermissions = { sheet = null }, onDone = { tick++ })
        sheet == "writing" -> EngineChoiceSheet(false,
            onDismiss = { sheet = null },
            onOpenPermissions = { sheet = null }, onDone = { tick++ })
        sheet?.startsWith("need:") == true -> PermissionNeededSheet(
            sheet!!.removePrefix("need:"),
            onDismiss = { sheet = null },
            onOpenPermissions = { sheet = null })
        sheet == "shizukuFix" -> MiraBottomSheet("Shizuku grant blocked",
            if (ShizukuShell.isColorOs())
                "ColorOS is limiting ADB permission, so Shizuku cannot grant " +
                    "MiraHz yet.\n\n" +
                    "1. Open Developer options.\n" +
                    "2. Turn ON \"Disable permission monitoring\" - if the switch " +
                    "is named only \"Permission monitoring\", turn that OFF. " +
                    "Newer ColorOS: \"Disable system optimization\" (near the " +
                    "bottom), turn it ON.\n" +
                    "3. Restart Shizuku (stop it, start it again).\n" +
                    "4. Come back here and tap Grant again."
            else
                "Shizuku did not grant MiraHz. Open Shizuku, check MiraHz in " +
                    "its authorized apps, restart Shizuku if needed, then tap " +
                    "Grant again. On Xiaomi enable \"USB debugging (Security " +
                    "settings)\" in Developer options first.",
            onDismiss = { sheet = null }) {
            DdOptionRow("Open Developer options", null, false, pal) {
                sheet = null
                openIntent(Intent(Settings.ACTION_APPLICATION_DEVELOPMENT_SETTINGS),
                    "Could not open Developer options")
            }
            DdOptionRow("Open Shizuku", null, false, pal) {
                sheet = null
                if (!ShizukuShell.openManager(c))
                    UiKit.pill(c, "Shizuku app not found")
            }
            DdOptionRow("Grant again", null, false, pal) {
                sheet = null; shizukuClick()
            }
        }
    }
}
