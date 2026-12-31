package com.rrs.dravion.compose

import android.app.TimePickerDialog
import android.content.Context
import android.content.Intent
import android.graphics.Color as AndroidColor
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.animation.expandVertically
import androidx.compose.animation.shrinkVertically
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.role
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.stateDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.rrs.dravion.Engine
import com.rrs.dravion.EventLog
import com.rrs.dravion.WindowRate
import com.rrs.dravion.Prefs
import com.rrs.dravion.R
import com.rrs.dravion.Writers
import com.rrs.dravion.ui.DisplayCheck
import com.rrs.dravion.ui.UiKit
import java.util.Locale
import kotlin.math.abs
import kotlin.math.roundToInt

// 0.11.7: one shared LTPO criteria (DisplayCheck). Read-only peek is
// composition-safe; ensureLtpo (persist+log on change) runs in a
// LaunchedEffect off the composition path.
private fun ddIsLtpo(c: Context): Boolean = DisplayCheck.isLtpo(c)

private fun ddRestartOverlay(c: Context) {
    if (!Prefs.boolSafe(c, "dr_show_refresh_rate", false)) return
    try {
        val i = Intent().setClassName(c, "com.rrs.dravion.services.DravionRateOverlayService")
        c.stopService(i); c.startService(i)
    } catch (e: Exception) {
        EventLog.log(c, "W", "Overlay", "restart failed ${e.message}")
    }
}

/**
 * 0.12.5 minimizable section header: a proper MiraHz card row, same
 * language as the setting rows inside (pale sage icon circle, bold
 * title, grey state summary under it, small chevron circle on the
 * right that rotates down when expanded). The card surface + glow
 * shadow come from the section wrapper, so header and expanded
 * content read as one card. Full-width 68dp tap target; ripple is
 * clipped to the header only (square bottom corners while expanded,
 * so it never washes over the content). Motion off = no rotation
 * animation. TalkBack gets one merged node: title + summary +
 * Expanded/Collapsed state, Button role.
 */
@Composable
internal fun DdSectionHeader(iconRes: Int, text: String, summary: String?,
                            expanded: Boolean, searching: Boolean,
                            pal: DdPalette, onToggle: () -> Unit) {
    val rot by animateFloatAsState(if (expanded) 90f else 0f,
        tween((260 * miraAnimScale(LocalContext.current)).toInt()),
        label = "sectionChevron")
    val shape = if (expanded)
        RoundedCornerShape(topStart = 26.dp, topEnd = 26.dp)
    else RoundedCornerShape(26.dp)
    Row(Modifier.fillMaxWidth().heightIn(min = 68.dp).clip(shape)
        .semantics(mergeDescendants = true) {
            contentDescription =
                if (summary.isNullOrEmpty()) "$text section"
                else "$text section, $summary"
            stateDescription = if (expanded) "Expanded" else "Collapsed"
        }
        .then(if (searching) Modifier
              else Modifier.miraClickable(role = Role.Button) { onToggle() })
        .padding(horizontal = 14.dp, vertical = 11.dp),
        verticalAlignment = Alignment.CenterVertically) {
        DdIconTile(iconRes, text, pal, size = 46)
        Column(Modifier.weight(1f).padding(horizontal = 13.dp)) {
            Text(text, color = pal.text, fontSize = 16.sp,
                fontWeight = FontWeight.Bold, maxLines = 1,
                overflow = TextOverflow.Ellipsis)
            if (!summary.isNullOrEmpty()) {
                Text(summary, color = pal.muted, fontSize = 13.sp,
                    maxLines = 2, overflow = TextOverflow.Ellipsis,
                    modifier = Modifier.padding(top = 2.dp))
            }
        }
        Box(Modifier.size(30.dp).clip(CircleShape).background(pal.sage),
            contentAlignment = Alignment.Center) {
            Box(Modifier.rotate(rot)) { DdChevron(pal) }
        }
    }
}

// Inner row glow is capped at 10dp (0.12.5): rows sit 12dp inside
// the section card, so the 16dp 'glow' shadow level would clip at
// the card edge. The section card itself keeps the full glow.
@Composable
private fun DdRowCard(iconRes: Int, title: String, sub: String?, pal: DdPalette,
                      alpha: Float = 1f, onClick: (() -> Unit)? = null,
                      trailing: @Composable () -> Unit = { DdChevron(pal) }) {
    Row(Modifier.fillMaxWidth().padding(bottom = 10.dp).heightIn(min = 72.dp)
        .alpha(alpha).shadow(minOf(pal.glowDp, 10).dp, RoundedCornerShape(26.dp),
            ambientColor = pal.accentReadable, spotColor = pal.accentReadable)
        .clip(RoundedCornerShape(26.dp)).background(pal.cardInner)
        .then(if (onClick != null) Modifier.miraClickable { onClick() } else Modifier)
        .padding(horizontal = 16.dp, vertical = 12.dp),
        verticalAlignment = Alignment.CenterVertically) {
        DdIconTile(iconRes, title, pal)
        Column(Modifier.weight(1f).padding(horizontal = 14.dp)) {
            Text(title, color = pal.text, fontSize = 16.sp, fontWeight = FontWeight.Bold)
            if (sub != null) Text(sub, color = pal.muted, fontSize = 13.sp,
                modifier = Modifier.padding(top = 2.dp))
        }
        trailing()
    }
}

@Composable
fun SettingsScreen(onOpenPermissions: () -> Unit = {},
                   onOpenDiagnostics: () -> Unit = {},
                   bottomContentPadding: Dp = 16.dp,
                   topContentPadding: Dp = 14.dp) {
    val c = LocalContext.current
    val activity = c.ddActivity()
    var tick by remember { mutableIntStateOf(0) }
    val pal = ddRememberPalette(tick)
    val ui = Prefs.ui(c)
    // Search + open sheet survive rotation/process death (bug 47).
    var query by rememberSaveable { mutableStateOf("") }
    var sheet by rememberSaveable { mutableStateOf<String?>(null) }
    fun bump() { tick++ }
    // Appearance picks apply live by recomposition (bug 33): no activity
    // recreate, so the sheet, scroll position and search query survive,
    // the pill is not killed, and theme + accent can be picked in one
    // visit. MiraTheme/ddRememberPalette listen to the appearance prefs.
    fun applyAppearance(msg: String) {
        EventLog.log(c, "I", "Appearance", msg)
        bump()
        UiKit.pill(c, msg)
    }

    val overlayOn = Prefs.boolSafe(ui, "dr_show_refresh_rate", false) &&
        Settings.canDrawOverlays(c)
    val smartPkg = Prefs.stringSafe(ui, "dr_smart_suggest_pkg", "") ?: ""
    val smartVisible = smartPkg.isNotEmpty() &&
        !Prefs.boolSafe(ui, "dr_smart_dismiss_$smartPkg", false)
    fun vis(words: String, base: Boolean = true): Boolean {
        if (!base) return false
        val tokens = query.trim().lowercase(Locale.US)
            .split(Regex("\\s+")).filter { it.isNotEmpty() }
        if (tokens.isEmpty()) return true
        // Multi-word/token match (bug 36): every typed word must match
        // some keyword, so "vibration strength", "shadow intensity" and
        // "dark mode" all find the Appearance row.
        val blob = words.split(" ")
        return tokens.all { token ->
            words.contains(token) || blob.any { it.startsWith(token) }
        }
    }
    // Exact search blobs from the Kotlin/Fix229 settings index.
    val kw = mapOf(
        "engine" to "active engine switch usage accessibility detection writing modify wireless shizuku permission writes rates battery notification",
        "refresh" to "refresh method override auto aosp forced samsung engine",
        "permissions" to "permissions usage access shizuku accessibility modify system settings wireless debugging pairing overlay notification engine detection writing",
        "boot" to "start after restart boot autostart background reboot engine",
        "smart" to "smart session suggestion 90hz long session",
        "batteryHead" to "battery refresh threshold limit method automation",
        "battery" to "battery limit threshold 60hz automation",
        "batteryLevel" to "battery threshold level percent automation",
        "battSavers" to "battery saver switches save mah drain",
        "bsFast" to "fast background checks monitor polling battery saver mah",
        "bsWatch" to "rate watchdog reconcile reapply battery saver mah",
        "bsRescue" to "usage rescue check accessibility battery saver mah",
        "bsLog" to "event log diagnostics storage battery saver mah",
        "bsWireless" to "wireless keepalive ping reconnect battery saver mah",
        "bsOverlay" to "fast overlay updates panel frame battery saver mah",
        "bsDiag" to "diagnostics live refresh log battery saver mah",
        "bsScreen" to "screen live updates service card permissions battery saver mah",
        "bsAnim" to "animations effects glow transitions pill wave battery saver mah",
        "bsRipple" to "ripple effects tapped buttons battery saver mah",
        "bsVib" to "click vibrations haptic taps battery saver mah",
        "schedules" to "schedule schedules night power saver battery saver rule time automation",
        "touch" to "touch adaptive idle ltpo scroll rate automation",
        "appearance" to "appearance theme light dark system mode grid density compact default large animation intensity amoled mode dynamic colors accent color colour motion shadow intensity ripple effects haptic vibration strength click vibrations effects switch display",
        "showRate" to "show refresh rate overlay hz developer options display",
        "devRate" to "developer refresh rate show_refresh_rate system modify settings hz display overlay",
        "ovEngine" to "overlay engine panel live estimate auto surfaceflinger latency shizuku hz display",
        "ovSize" to "overlay size slider text font sp preview display",
        "ovAccent" to "overlay accent switch use color colour display",
        "ovColor" to "overlay colour color slider hue text font sp preview display",
        "ovPill" to "overlay pill background drag move hz display",
        "ovOpacity" to "overlay opacity transparent alpha slider hz display",
        "ovHz" to "overlay colour color by refresh rate hz display",
        "ovIdle" to "overlay dim idle fade hz display",
        "anim" to "animation scale window transition animator speed simple advanced preset shizuku wireless",
        "diagnostics" to "diagnostics log foreground engine error hz refresh data about",
        "backup" to "backup restore save load file export import settings data about",
        "reset" to "reset values applications categories clear default auto data about"
    )
    fun v(key: String): Boolean = when (key) {
        "smart" -> vis(kw[key]!!, smartVisible)
        "ovEngine", "ovSize", "ovAccent", "ovColor", "ovPill", "ovOpacity",
        // Overlay rows stay findable in search even while the overlay
        // itself is off (bug 36); they only hide when not searching.
        "ovHz", "ovIdle" -> vis(kw[key]!!, overlayOn || query.isNotBlank())
        else -> vis(kw[key]!!)
    }
    val battRowKeys = listOf("bsFast", "bsWatch", "bsRescue", "bsLog",
        "bsWireless", "bsOverlay", "bsDiag", "bsScreen", "bsAnim",
        "bsRipple", "bsVib")
    val battSaversVisible = v("battSavers") || battRowKeys.any { v(it) }
    val anyVisible = kw.keys.any { v(it) }

    // 0.12.4 collapsible sections. Collapsed state lives in prefs
    // (plain booleans, safe-read), so rotation and process death
    // restore it with no saved-state parcelable involved. While
    // searching, every section with a match is forced open so a
    // collapsed section can never hide a search result; the stored
    // collapsed state is untouched and returns when search clears.
    val searching = query.isNotBlank()
    val sectionAnimMs = (280 * miraAnimScale(c)).toInt()
    @Composable
    fun DdSection(key: String, iconRes: Int, title: String, summary: String?,
                  visible: Boolean, content: @Composable () -> Unit) {
        if (!visible) return
        val expanded = searching || !Prefs.sectionCollapsed(c, key)
        // 0.12.5: header + content live in ONE rounded card (card
        // surface, accent glow shadow, same rhythm as the setting
        // rows). Inner rows use the lighter cardInner surface so
        // they stay readable on it in Light/Dark/AMOLED. Content
        // is inset 12dp; the rows' own 10dp bottom padding
        // becomes the card's bottom padding.
        // 0.12.9: collapsed/minimized section cards get a bit
        // more gap (16dp) so they look separated; expanded
        // sections keep the tighter 10dp rhythm.
        Column(Modifier.fillMaxWidth()
            .padding(bottom = if (expanded) 10.dp else 16.dp)
            .shadow(pal.glowDp.dp, RoundedCornerShape(26.dp),
                ambientColor = pal.accentReadable,
                spotColor = pal.accentReadable)
            .clip(RoundedCornerShape(26.dp)).background(pal.card)) {
            DdSectionHeader(iconRes, title, summary, expanded,
                searching, pal) {
                ui.edit().putBoolean(key, expanded).apply(); bump()
            }
            AnimatedVisibility(expanded,
                enter = expandVertically(tween(sectionAnimMs)),
                exit = shrinkVertically(tween(sectionAnimMs))) {
                Column(Modifier.padding(horizontal = 12.dp)) { content() }
            }
        }
    }

    // Keyboard blank-space rule (0.12.9, kept in 0.12.12):
    // edge-to-edge window does not resize for the keyboard, so
    // imePadding keeps the list bottom at the keyboard top in
    // both the tab and the standalone activity. The tab host
    // passes a small end padding while the keyboard is up
    // (16dp) and the full dock clearance only when it is down,
    // so no blank strip stacks on top of imePadding.
    Column(Modifier.fillMaxSize().background(pal.bg).statusBarsPadding()
        .imePadding()
        .verticalScroll(rememberScrollState())
        .padding(horizontal = 16.dp)) {
        Spacer(Modifier.height(topContentPadding))
        DdSearchField(query, "Search settings...", pal, Modifier.fillMaxWidth()) {
            query = it
        }
        Spacer(Modifier.height(12.dp))

        // ---------- Engine ----------
        DdSection(Prefs.SECTION_ENGINE, R.drawable.dr_ic_bolt, "Engine",
            (if (ddDetectionChoice(c) == "usage") "Usage Access"
             else "Accessibility") + " + " + when (ddWriterChoice(c)) {
                "wireless" -> "Wireless"; "shizuku" -> "Shizuku"
                else -> "Modify" },
            v("engine") || v("refresh") || v("permissions") ||
                v("boot") || v("smart")) {
        if (v("engine")) {
            val det = if (ddDetectionChoice(c) == "usage") "Usage Access" else "Accessibility"
            val wr = when (ddWriterChoice(c)) {
                "wireless" -> "Wireless"; "shizuku" -> "Shizuku"; else -> "Modify"
            }
            Column(Modifier.fillMaxWidth().padding(bottom = 10.dp)
                .clip(RoundedCornerShape(28.dp)).background(pal.cardInner)
                .miraClickable { sheet = "engine" }.padding(20.dp)) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    DdIconTile(R.drawable.dr_ic_bolt, "Active Engine", pal)
                    Column(Modifier.weight(1f).padding(start = 14.dp)) {
                        Text("Active Engine", color = pal.text, fontSize = 18.sp,
                            fontWeight = FontWeight.Bold)
                        Text("Detection + rate writer. Best battery: " +
                            "Accessibility + Modify.",
                            color = pal.muted, fontSize = 13.sp,
                            modifier = Modifier.padding(top = 3.dp))
                    }
                }
                // Two lines, fully visible: detection / writing.
                Box(Modifier.fillMaxWidth().padding(top = 14.dp).heightIn(min = 56.dp)
                    .clip(RoundedCornerShape(999.dp)).background(pal.accentC)
                    .miraClickable { sheet = "engine" }.padding(vertical = 10.dp),
                    contentAlignment = Alignment.Center) {
                    Text("Detection: $det\nWriting: $wr", color = pal.onAccent,
                        fontSize = 15.sp, fontWeight = FontWeight.Bold,
                        textAlign = TextAlign.Center)
                }
            }
        }
        if (v("refresh")) {
            val m = Prefs.stringSafe(ui, "overrideRefreshMode", "AUTO") ?: "AUTO"
            val brand = (Build.MANUFACTURER + " " + Build.BRAND).lowercase(Locale.US)
            val autoName = when {
                brand.contains("samsung") -> "Samsung"
                brand.contains("vivo") || brand.contains("iqoo") -> "Vivo"
                brand.contains("oneplus") || brand.contains("oppo") ||
                    brand.contains("realme") -> "Forced"
                brand.contains("xiaomi") || brand.contains("redmi") ||
                    brand.contains("poco") -> "Xiaomi"
                else -> "Aosp"
            }
            val label = when (m) {
                "SAMSUNG" -> "Samsung"; "FORCED" -> "Forced"; "AOSP" -> "AOSP"
                "VIVO" -> "Vivo"; "XIAOMI" -> "Xiaomi"
                else -> "Auto ($autoName)"
            }
            DdRowCard(R.drawable.dr_ic_refresh, "Refresh method", label, pal,
                onClick = { sheet = "refresh" })
        }
        if (v("permissions")) {
            DdRowCard(R.drawable.dr_ic_shield, "Permissions",
                "What each permission does",
                pal, onClick = {
                    try { onOpenPermissions() } catch (e: Exception) {
                        EventLog.log(c, "E", "Settings",
                            "permissions open failed ${e.message}")
                        UiKit.pill(c, "Could not open Permissions")
                    }
                })
        }
        if (v("boot")) {
            val on = Prefs.boolSafe(ui, "dr_boot_autostart", true)
            DdRowCard(R.drawable.dr_ic_bolt, "Start after restart",
                "Run in the background after phone restart", pal,
                onClick = {
                    ui.edit().putBoolean("dr_boot_autostart", !on).apply(); bump()
                    EventLog.log(c, "I", "Settings",
                        "Start after restart ${if (!on) "ON" else "OFF"}")
                    UiKit.pill(c, if (!on) "Start after restart applied"
                        else "Start after restart off")
                }) {
                DdSwitch(on, true, pal) { nv ->
                    ui.edit().putBoolean("dr_boot_autostart", nv).apply(); bump()
                    EventLog.log(c, "I", "Settings",
                        "Start after restart ${if (nv) "ON" else "OFF"}")
                    UiKit.pill(c, if (nv) "Start after restart applied"
                        else "Start after restart off")
                }
            }
        }
        if (v("smart")) {
            val label = try {
                c.packageManager.getApplicationLabel(
                    c.packageManager.getApplicationInfo(smartPkg, 0)).toString()
            } catch (_: Exception) { smartPkg }
            Column(Modifier.fillMaxWidth().padding(bottom = 10.dp)
                .clip(RoundedCornerShape(28.dp)).background(pal.cardInner).padding(20.dp)) {
                Text("Smart Session", color = pal.text, fontSize = 17.sp,
                    fontWeight = FontWeight.Bold)
                Text("Long 120Hz session in $label. 90Hz may be more stable.",
                    color = pal.muted, fontSize = 14.sp,
                    modifier = Modifier.padding(top = 4.dp, bottom = 14.dp))
                Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                    Box(Modifier.weight(1f).heightIn(min = 52.dp)
                        .clip(RoundedCornerShape(999.dp)).background(pal.accentC)
                        .miraClickable {
                            if (smartPkg.isNotEmpty()) {
                                Prefs.user(c).edit().putInt(smartPkg, 90).apply()
                                ui.edit().remove("dr_smart_suggest_pkg").apply()
                                EventLog.log(c, "I", "Smart",
                                    "Smart Session: set $smartPkg to 90Hz")
                                if (Prefs.serviceOn(c) &&
                                    Engine.foregroundPkg == smartPkg) {
                                    Engine.applyForAsync(c, smartPkg, true) { ok, hz ->
                                        UiKit.pill(c, if (ok) "${hz}Hz applied"
                                            else "90Hz saved · apply failed")
                                    }
                                } else {
                                    UiKit.pill(c, "90Hz saved")
                                }
                            } else {
                                UiKit.pill(c, "90Hz saved")
                            }
                            bump()
                        }.padding(vertical = 14.dp), contentAlignment = Alignment.Center) {
                        Text("Apply 90Hz", color = pal.onAccent, fontSize = 15.sp,
                            fontWeight = FontWeight.Bold)
                    }
                    Box(Modifier.weight(1f).heightIn(min = 52.dp)
                        .clip(RoundedCornerShape(999.dp)).background(pal.card)
                        .miraClickable {
                            if (smartPkg.isNotEmpty()) {
                                ui.edit().putBoolean("dr_smart_dismiss_$smartPkg", true)
                                    .remove("dr_smart_suggest_pkg").apply()
                                EventLog.log(c, "I", "Smart",
                                    "Smart Session suggestion dismissed")
                            }
                            bump(); UiKit.pill(c, "Smart Session dismissed")
                        }.padding(vertical = 14.dp), contentAlignment = Alignment.Center) {
                        Text("Dismiss", color = pal.text, fontSize = 15.sp,
                            fontWeight = FontWeight.Bold)
                    }
                }
            }
        }

        }
        // ---------- Battery ----------
        DdSection(Prefs.SECTION_BATTERY, R.drawable.dr_ic_battery, "Battery",
            if (Prefs.boolSafe(ui, "batteryEnabled", false))
                "60Hz below " +
                    (Prefs.stringSafe(ui, "batteryLevel", "15") ?: "15") + "%"
            else "Limit off",
            v("batteryHead") || v("battery") || v("batteryLevel") ||
                battSaversVisible) {
        val battOn = Prefs.boolSafe(ui, "batteryEnabled", false)
        val battLevel = Prefs.stringSafe(ui, "batteryLevel", "15") ?: "15"
        fun setBattery(on: Boolean) {
            ui.edit().putBoolean("batteryEnabled", on).apply(); bump()
            Engine.refresh(c)
            EventLog.log(c, "I", "Settings", "Battery limit ${if (on) "on" else "off"}")
            UiKit.pill(c, if (on) "Battery limit on applied" else "Battery limit off")
        }
        if (v("batteryHead")) {
            DdRowCard(R.drawable.dr_ic_battery, "Battery & refresh",
                if (battOn) "Battery limit on · 60Hz below $battLevel%"
                else "Battery limit off", pal, onClick = { setBattery(!battOn) })
        }
        if (v("battery")) {
            DdRowCard(R.drawable.dr_ic_battery, "Battery limit",
                "Use 60Hz below the chosen level", pal,
                onClick = { setBattery(!battOn) }) {
                DdSwitch(battOn, true, pal) { setBattery(it) }
            }
        }
        if (v("batteryLevel")) {
            DdRowCard(R.drawable.dr_ic_battery, "Battery threshold", "$battLevel%",
                pal, alpha = if (battOn) 1f else 0.55f,
                onClick = { sheet = "batteryLevel" })
        }


        // ---------- Battery saver switches (0.12.3) ----------
        // One row per background feature that spends battery.
        // mAh figures are ESTIMATES from wakeup/poll/IO counts in
        // the code, not measured per-feature drain (Android cannot
        // attribute mAh to one feature). OFF really stops the work.
        if (battSaversVisible) {
            // Minimizable sub-group (default collapsed): the header
            // card toggles the 11 switches. Search forces it open
            // and shows only matching rows.
            val saversExpanded = searching ||
                !Prefs.sectionCollapsed(c, Prefs.SECTION_BATT_SAVERS)
            val saversOff = listOf(Prefs.BATT_FAST_CHECKS,
                Prefs.BATT_RECONCILE, Prefs.BATT_USAGE_RESCUE,
                Prefs.BATT_EVENT_LOG, Prefs.BATT_WIRELESS_KEEPALIVE,
                Prefs.BATT_OVERLAY_FAST, Prefs.BATT_DIAG_REFRESH,
                Prefs.BATT_SCREEN_UPDATES, "dr_motion_fx",
                "dr_ripple_fx").count { !Prefs.boolSafe(c, it, true) }
            val saversRot by animateFloatAsState(
                if (saversExpanded) 90f else 0f, tween(sectionAnimMs),
                label = "saversChevron")
            Row(Modifier.fillMaxWidth().padding(bottom = 10.dp)
                .heightIn(min = 72.dp)
                .shadow(minOf(pal.glowDp, 10).dp, RoundedCornerShape(26.dp),
                    ambientColor = pal.accentReadable,
                    spotColor = pal.accentReadable)
                .clip(RoundedCornerShape(26.dp)).background(pal.cardInner)
                .semantics {
                    contentDescription = "Battery saver switches, " +
                        "11 switches, estimated mAh per day each"
                    stateDescription =
                        if (saversExpanded) "Expanded" else "Collapsed"
                }
                .then(if (searching) Modifier else Modifier.miraClickable(
                    role = Role.Button) {
                    ui.edit().putBoolean(Prefs.SECTION_BATT_SAVERS,
                        saversExpanded).apply(); bump()
                })
                .padding(horizontal = 16.dp, vertical = 12.dp),
                verticalAlignment = Alignment.CenterVertically) {
                DdIconTile(R.drawable.dr_ic_leaf, "Battery saver switches", pal)
                Column(Modifier.weight(1f).padding(horizontal = 14.dp)) {
                    Text("Battery saver switches", color = pal.text,
                        fontSize = 16.sp, fontWeight = FontWeight.Bold)
                    Text(if (saversExpanded)
                        "Off stops that work. Estimates vary with " +
                            "screen-on time; monitor switches overlap, " +
                            "so all-off saves less than the sum. Rate " +
                            "apply is never switched off."
                    else "11 switches · est. mAh/day each" +
                        if (saversOff > 0) " · $saversOff off" else "",
                        color = pal.muted, fontSize = 13.sp,
                        modifier = Modifier.padding(top = 2.dp))
                }
                Box(Modifier.size(32.dp).clip(CircleShape)
                    .background(pal.sage), contentAlignment = Alignment.Center) {
                    Box(Modifier.rotate(saversRot)) { DdChevron(pal) }
                }
            }
            AnimatedVisibility(saversExpanded,
                enter = expandVertically(tween(sectionAnimMs)),
                exit = shrinkVertically(tween(sectionAnimMs))) {
            Column {
            @Composable
            fun battRow(searchKey: String, icon: Int, title: String,
                        sub: String, key: String, def: Boolean = true,
                        onToggled: (Boolean) -> Unit = {}) {
                if (!v(searchKey) && !v("battSavers")) return
                val on = Prefs.boolSafe(c, key, def)
                fun set(nv: Boolean) {
                    // Event log: write the final line before it
                    // goes quiet; log again once it is back on.
                    if (key == Prefs.BATT_EVENT_LOG && !nv) {
                        EventLog.log(c, "I", "Settings",
                            "Event log turned OFF (battery switch)")
                    }
                    ui.edit().putBoolean(key, nv).apply(); bump()
                    if (key != Prefs.BATT_EVENT_LOG || nv) {
                        EventLog.log(c, "I", "Settings",
                            "$title ${if (nv) "ON" else "OFF"} (battery switch)")
                    }
                    onToggled(nv)
                    UiKit.pill(c, "$title ${if (nv) "on" else "off"}")
                }
                DdRowCard(icon, title, sub, pal, onClick = { set(!on) }) {
                    DdSwitch(on, true, pal) { set(it) }
                }
            }
            battRow("bsFast", R.drawable.dr_ic_refresh, "Fast background checks",
                "Checks every 0.5-2s (5s screen off). Off: " +
                    "2-10s (30s off), slower detection. " +
                    "Estimated ~5-30 mAh/day saved when off.",
                Prefs.BATT_FAST_CHECKS) {
                com.rrs.dravion.services.ForegroundDetectorService.pokePoll()
            }
            battRow("bsWatch", R.drawable.dr_ic_shield, "Rate watchdog",
                "Re-applies the rate if the system changed it. " +
                    "Off: app switches and schedule/power still " +
                    "apply. Estimated ~2-8 mAh/day saved when off.",
                Prefs.BATT_RECONCILE)
            battRow("bsRescue", R.drawable.dr_ic_usage, "Usage rescue check",
                "Accessibility mode only: Usage Access check " +
                    "every 4s for a missed switch. Off: no query. " +
                    "Estimated ~3-10 mAh/day saved when off.",
                Prefs.BATT_USAGE_RESCUE)
            battRow("bsLog", R.drawable.dr_ic_list, "Event log",
                "One log line per event. Off: nothing written, " +
                    "Diagnostics last change pauses; crash card " +
                    "still saves. Estimated ~1-3 mAh/day saved when off.",
                Prefs.BATT_EVENT_LOG)
            battRow("bsWireless", R.drawable.dr_ic_wifi, "Wireless keepalive",
                "Wireless writer only: ping every 45s. Off: " +
                    "reconnects only when a rate applies. " +
                    "Estimated ~2-8 mAh/day saved when off.",
                Prefs.BATT_WIRELESS_KEEPALIVE) { nv ->
                if (nv) try {
                    com.rrs.dravion.wireless.DravionWireless
                        .refreshKeepAlive(c)
                } catch (_: Exception) {}
            }
            battRow("bsOverlay", R.drawable.dr_ic_bolt, "Fast overlay updates",
                "Overlay on only: read every 2s / every frame. " +
                    "Off: every 10s / short bursts. Est. " +
                    "~10-40 mAh/day while on, most saved when off.",
                Prefs.BATT_OVERLAY_FAST) { ddRestartOverlay(c) }
            battRow("bsDiag", R.drawable.dr_ic_terminal, "Diagnostics live refresh",
                "Diagnostics open only: log re-read every 2s. " +
                    "Off: loads once. Estimated ~1 mAh/day saved " +
                    "when off (more if left open all day).",
                Prefs.BATT_DIAG_REFRESH)
            battRow("bsScreen", R.drawable.dr_ic_refresh, "Screen live updates",
                "App open only: Service card and Permissions " +
                    "refresh every 1.5-2s. Off: refresh on return. " +
                    "Estimated ~1 mAh/day saved when off.",
                Prefs.BATT_SCREEN_UPDATES)
            battRow("bsAnim", R.drawable.dr_ic_palette, "Animations & effects",
                "Glow, transitions, switch spring, pill wave " +
                    "(pull-to-refresh wave still spins). " +
                    "Estimated ~1-5 mAh/day saved when off.",
                "dr_motion_fx")
            battRow("bsRipple", R.drawable.dr_ic_palette, "Ripple effects",
                "Accent ripple on tapped buttons. " +
                    "Estimated under 1-2 mAh/day saved when off.",
                "dr_ripple_fx")
            battRow("bsVib", R.drawable.dr_ic_phone, "Click vibrations",
                "Short vibration on every tap and slider step, " +
                    "whole app. Off by default. " +
                    "Estimated under 1 mAh/day saved when off.",
                "dr_haptic_fx", def = false)
            }
            }
        }
        }
        // ---------- Automation ----------
        DdSection(Prefs.SECTION_AUTOMATION, R.drawable.dr_ic_tune, "Automation",
            listOfNotNull(
                if (Prefs.boolSafe(Prefs.rules(c), "sched_on", false))
                    "Schedule on" else null,
                if (Prefs.boolSafe(Prefs.rules(c), "power_on", false))
                    "Power saver on" else null,
                if (Prefs.boolSafe(ui, "dr_touch_adaptive", false))
                    "Touch Adaptive on" else null
            ).joinToString(" · ").ifEmpty { "All off" },
            v("schedules") || v("touch")) {
        if (v("schedules")) {
            DdRowCard(R.drawable.dr_ic_battery, "Schedules and power saver",
                "60Hz at night, low battery rule", pal,
                onClick = { sheet = "rules" })
        }
        if (v("touch")) {
            var ltpo by remember { mutableStateOf(ddIsLtpo(c)) }
            LaunchedEffect(Unit) {
                ltpo = kotlinx.coroutines.withContext(
                    kotlinx.coroutines.Dispatchers.IO) { DisplayCheck.ensureLtpo(c) }
            }
            // Prefs write in an effect, never in the composition body:
            // LTPO displays do touch adaptation themselves, so the
            // setting is forced off (same behaviour as before).
            LaunchedEffect(ltpo) {
                if (ltpo && Prefs.boolSafe(ui, "dr_touch_adaptive", false)) {
                    ui.edit().putBoolean("dr_touch_adaptive", false).apply()
                }
            }
            if (ltpo) {
                DdRowCard(R.drawable.dr_ic_phone, "Touch Adaptive",
                    "Your LTPO display already does this", pal, alpha = 0.55f,
                    onClick = { UiKit.pill(c, "Your LTPO display already does this") }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text("Off · LTPO", color = pal.muted, fontSize = 13.sp,
                            fontWeight = FontWeight.Bold)
                        DdSwitch(false, false, pal) {}
                    }
                }
            } else {
                val on = Prefs.boolSafe(ui, "dr_touch_adaptive", false)
                fun setTouch(nv: Boolean) {
                    ui.edit().putBoolean("dr_touch_adaptive", nv).apply(); bump()
                    Engine.refresh(c)
                    EventLog.log(c, "I", "Smart",
                        "Touch Adaptive turned ${if (nv) "ON" else "OFF"}")
                    UiKit.pill(c, if (nv) "Touch Adaptive applied" else "Touch Adaptive off")
                    if (nv && ddDetectionChoice(c) != "accessibility") {
                        UiKit.pill(c,
                            "Works with Accessibility engine (Usage Access has no touch signal)")
                    }
                }
                DdRowCard(R.drawable.dr_ic_phone, "Touch Adaptive",
                    "Standard display: touch for max rate, idle drops to 60Hz", pal,
                    onClick = { setTouch(!on) }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text(if (on) "Active" else "Off", color = pal.muted,
                            fontSize = 13.sp, fontWeight = FontWeight.Bold)
                        DdSwitch(on, true, pal) { setTouch(it) }
                    }
                }
            }
        }

        }
        // ---------- Appearance ----------
        DdSection(Prefs.SECTION_APPEARANCE, R.drawable.dr_ic_palette, "Appearance",
            UiKit.themeMode(c).replaceFirstChar { it.uppercase() } +
                " · " + (Prefs.stringSafe(ui, "dr_accent", "lime") ?: "lime")
                    .replaceFirstChar { it.uppercase() },
            v("appearance")) {
            if (v("appearance")) {
            val theme = UiKit.themeMode(c)
                .replaceFirstChar { it.uppercase() }
            val accent = (Prefs.stringSafe(ui, "dr_accent", "lime") ?: "lime")
                .replaceFirstChar { it.uppercase() }
            DdRowCard(R.drawable.dr_ic_palette, "Appearance",
                "$theme theme · $accent accent · effects", pal,
                onClick = { sheet = "appearance" })
        }

        }
        // ---------- Refresh overlay ----------
        DdSection(Prefs.SECTION_OVERLAY, R.drawable.dr_ic_phone, "Refresh overlay",
            if (overlayOn) "On" else "Off",
            v("showRate") || v("devRate") || v("ovEngine") || v("ovSize") ||
                v("ovAccent") || v("ovColor") || v("ovPill") ||
                v("ovOpacity") || v("ovHz") || v("ovIdle")) {
        if (v("showRate")) {
            fun setShow(nv: Boolean) {
                if (nv && !Settings.canDrawOverlays(c)) {
                    ui.edit().putBoolean("dr_show_refresh_rate", false).apply(); bump()
                    EventLog.log(c, "W", "Overlay",
                        "Display over other apps permission missing")
                    UiKit.pill(c, "Allow MiraHz to display over other apps, " +
                        "then turn Show refresh rate on again")
                    try {
                        c.startActivity(Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                            Uri.parse("package:${c.packageName}")))
                    } catch (e: Exception) {
                        EventLog.log(c, "E", "Overlay",
                            "overlay permission intent failed ${e.message}")
                    }
                    return
                }
                ui.edit().putBoolean("dr_show_refresh_rate", nv).apply()
                try {
                    val i = Intent().setClassName(c,
                        "com.rrs.dravion.services.DravionRateOverlayService")
                    if (nv) c.startService(i) else c.stopService(i)
                } catch (e: Exception) {
                    EventLog.log(c, "E", "Overlay",
                        "service ${if (nv) "start" else "stop"} failed ${e.message}")
                }
                bump()
                EventLog.log(c, "I", "Overlay",
                    "Show refresh rate ${if (nv) "ON" else "OFF"}")
                UiKit.pill(c, if (nv) "MiraHz overlay on. Drag it to move it"
                    else "Show refresh rate off")
            }
            DdRowCard(R.drawable.dr_ic_bolt, "Show refresh rate",
                "Overlay like Developer Options", pal,
                onClick = { setShow(!overlayOn) }) {
                DdSwitch(overlayOn, true, pal) { setShow(it) }
            }
        }
        if (v("devRate")) {
            val devOn = try {
                Settings.System.getInt(c.contentResolver, "show_refresh_rate", 0) == 1
            } catch (_: Exception) { false }
            fun setDev(nv: Boolean) {
                if (!Settings.System.canWrite(c)) {
                    bump()
                    EventLog.log(c, "W", "Overlay",
                        "Permission needed: Modify system settings (developer show_refresh_rate)")
                    UiKit.pill(c, "Permission needed: Modify system settings")
                    return
                }
                try {
                    Settings.System.putInt(c.contentResolver, "show_refresh_rate",
                        if (nv) 1 else 0)
                    val back = Settings.System.getInt(c.contentResolver,
                        "show_refresh_rate", -1)
                    EventLog.log(c, "I", "Overlay",
                        "Developer show_refresh_rate direct Modify write " +
                            "put=${if (nv) 1 else 0} readback=$back")
                    bump()
                    if (back == (if (nv) 1 else 0)) {
                        UiKit.pill(c, if (nv)
                            "Developer show_refresh_rate written (1). If no system " +
                                "number appears, ColorOS ignores this key; MiraHz overlay still works"
                            else "Developer show_refresh_rate written (0)")
                    } else {
                        UiKit.pill(c,
                            "Developer show_refresh_rate write did not stick. See Diagnostics")
                    }
                } catch (e: Exception) {
                    bump()
                    EventLog.log(c, "E", "Overlay",
                        "Developer show_refresh_rate write failed " +
                            "${e.javaClass.simpleName} ${e.message}")
                    UiKit.pill(c, "Developer show_refresh_rate write failed. See Diagnostics")
                }
            }
            DdRowCard(R.drawable.dr_ic_settings, "Developer refresh rate",
                "System show_refresh_rate. ColorOS may ignore it.",
                pal, onClick = { setDev(!devOn) }) {
                DdSwitch(devOn, true, pal) { setDev(it) }
            }
        }
        if (v("ovEngine")) {
            val eng = Prefs.stringSafe(ui, "dr_overlay_engine", "panel") ?: "panel"
            val label = when (eng) {
                "live" -> "Live estimate"; "auto" -> "Auto (Panel, fallback Live)"
                else -> "Panel mode"
            }
            DdRowCard(R.drawable.dr_ic_settings, "Overlay engine",
                "$label · Panel = latency, Live = frame estimate",
                pal, onClick = { sheet = "overlayEngine" })
        }
        if (v("ovSize")) {
            var sp by remember { mutableIntStateOf(
                Prefs.intSafe(ui, "dr_overlay_text_sp", 12).coerceIn(8, 32)) }
            Column(Modifier.fillMaxWidth().padding(bottom = 10.dp)
                .clip(RoundedCornerShape(26.dp)).background(pal.cardInner)
                .padding(horizontal = 16.dp, vertical = 12.dp)) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    DdIconTile(R.drawable.dr_ic_list, "Overlay size", pal)
                    Text("Overlay size", color = pal.text, fontSize = 16.sp,
                        fontWeight = FontWeight.Bold,
                        modifier = Modifier.weight(1f).padding(start = 14.dp))
                    Text("${sp}sp", color = pal.muted, fontSize = 14.sp,
                        fontWeight = FontWeight.Bold)
                }
                DdSlider(sp.toFloat(), 8f..32f, pal, label = "Overlay size", valueLabel = { "${it.roundToInt()}sp" },
                    onValueChange = { sp = it.roundToInt() },
                    onFinished = {
                        ui.edit().putInt("dr_overlay_text_sp", sp).apply()
                        ddRestartOverlay(c)
                        UiKit.pill(c, "Overlay size ${sp}sp applied")
                    })
            }
        }
        @Composable
        fun overlaySwitchRow(key: String, icon: Int, title: String, sub: String,
                             prefKey: String, def: Boolean, label: String) {
            if (!v(key)) return
            val on = Prefs.boolSafe(ui, prefKey, def)
            fun set(nv: Boolean) {
                ui.edit().putBoolean(prefKey, nv).apply(); bump()
                ddRestartOverlay(c)
                EventLog.log(c, "I", "Overlay", "$prefKey=$nv")
                UiKit.pill(c, "$label ${if (nv) "applied" else "off"}")
            }
            DdRowCard(icon, title, sub, pal, onClick = { set(!on) }) {
                DdSwitch(on, true, pal) { set(it) }
            }
        }
        overlaySwitchRow("ovAccent", R.drawable.dr_ic_palette, "Use accent colour",
            "Overlay follows your accent colour", "dr_overlay_accent", false,
            "Overlay accent colour")
        if (v("ovColor")) {
            var hue by remember { mutableIntStateOf(
                Prefs.intSafe(ui, "dr_overlay_hue", 0).coerceIn(0, 360)) }
            Column(Modifier.fillMaxWidth().padding(bottom = 10.dp)
                .clip(RoundedCornerShape(26.dp)).background(pal.cardInner)
                .padding(horizontal = 16.dp, vertical = 12.dp)) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    DdIconTile(R.drawable.dr_ic_palette, "Overlay colour", pal)
                    Column(Modifier.weight(1f).padding(start = 14.dp)) {
                        Text("Overlay colour", color = pal.text, fontSize = 16.sp,
                            fontWeight = FontWeight.Bold)
                        Text("Far left = theme colour, then hue", color = pal.muted,
                            fontSize = 13.sp)
                    }
                    Text("120 Hz", fontSize = 15.sp, fontWeight = FontWeight.Bold,
                        color = if (hue <= 0) pal.accentReadable else Color(
                            AndroidColor.HSVToColor(
                                floatArrayOf(hue.toFloat(), 0.85f, 0.85f))))
                    Spacer(Modifier.width(10.dp))
                    Text(if (hue <= 0) "Theme" else "$hue°", color = pal.muted,
                        fontSize = 14.sp, fontWeight = FontWeight.Bold)
                }
                DdSlider(hue.toFloat(), 0f..360f, pal, label = "Overlay colour hue", valueLabel = { if (it <= 0f) "Theme" else "${it.roundToInt()}°" },
                    onValueChange = { hue = it.roundToInt() },
                    onFinished = {
                        ui.edit().putInt("dr_overlay_hue", hue).apply()
                        ddRestartOverlay(c)
                        UiKit.pill(c, if (hue <= 0) "Overlay colour: Theme applied"
                            else "Overlay colour $hue° applied")
                    })
            }
        }
        overlaySwitchRow("ovPill", R.drawable.dr_ic_leaf, "Pill background",
            "Rounded background behind the rate. Drag the overlay to move it",
            "dr_overlay_pill", true, "Overlay pill background")
        if (v("ovOpacity")) {
            var opacity by remember { mutableIntStateOf(
                Prefs.intSafe(ui, "dr_overlay_opacity", 100).coerceIn(30, 100)) }
            Column(Modifier.fillMaxWidth().padding(bottom = 10.dp)
                .clip(RoundedCornerShape(26.dp)).background(pal.cardInner)
                .padding(horizontal = 16.dp, vertical = 12.dp)) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    DdIconTile(R.drawable.dr_ic_leaf, "Overlay opacity", pal)
                    Text("Overlay opacity", color = pal.text, fontSize = 16.sp,
                        fontWeight = FontWeight.Bold,
                        modifier = Modifier.weight(1f).padding(start = 14.dp))
                    Text("$opacity%", color = pal.muted, fontSize = 14.sp,
                        fontWeight = FontWeight.Bold)
                }
                DdSlider(opacity.toFloat(), 30f..100f, pal, label = "Overlay opacity", valueLabel = { "${it.roundToInt()}%" },
                    onValueChange = { opacity = it.roundToInt() },
                    onFinished = {
                        ui.edit().putInt("dr_overlay_opacity", opacity).apply()
                        ddRestartOverlay(c)
                        UiKit.pill(c, "Overlay opacity $opacity% applied")
                    })
            }
        }
        overlaySwitchRow("ovHz", R.drawable.dr_ic_bolt, "Colour by refresh rate",
            "60, 90 and 120 Hz each get their own colour", "dr_overlay_hz_color",
            false, "Overlay colour by Hz")
        overlaySwitchRow("ovIdle", R.drawable.dr_ic_leaf, "Dim when idle",
            "Fades when the rate stops changing", "dr_overlay_idle_dim", false,
            "Overlay dim when idle")

        }
        // ---------- Animation scale ----------
        DdSection(Prefs.SECTION_ANIMATION, R.drawable.dr_ic_play, "Animation",
            String.format(Locale.US, "%.2fx", try {
                Settings.Global.getFloat(c.contentResolver,
                    Settings.Global.WINDOW_ANIMATION_SCALE, 1f)
            } catch (_: Exception) { 1f }),
            v("anim")) {
            if (v("anim")) DdAnimScaleCard(pal, tick) { bump() }
        }

        // ---------- Data and about ----------
        DdSection(Prefs.SECTION_DATA, R.drawable.dr_ic_info, "Data and about",
            "Diagnostics · Backup · Reset",
            v("diagnostics") || v("backup") || v("reset")) {
        if (v("diagnostics")) {
            DdRowCard(R.drawable.dr_ic_bolt, "Diagnostics",
                "Foreground app, Hz, engine, event log", pal,
                onClick = {
                    try {
                        val host = activity?.javaClass?.name ?: ""
                        if (host.endsWith("TabActivity") ||
                            host.endsWith("SettingsActivity")) {
                            // Known hosts do not pass onOpenDiagnostics;
                            // exact Kotlin behaviour opens the activity.
                            c.startActivity(Intent().setClassName(c,
                                "com.rrs.dravion.views.DiagnosticsActivity"))
                        } else onOpenDiagnostics()
                    } catch (e: Exception) {
                        EventLog.log(c, "E", "Settings",
                            "diagnostics open failed ${e.message}")
                        UiKit.pill(c, "Could not open Diagnostics")
                    }
                })
        }
        if (v("backup")) {
            DdRowCard(R.drawable.dr_ic_refresh, "Backup and restore",
                "Save or load settings file", pal, onClick = { sheet = "backup" })
        }
        if (v("reset")) {
            DdRowCard(R.drawable.dr_ic_refresh, "Reset values",
                "Applications or Categories", pal, onClick = { sheet = "reset" })
        }
        }
        if (!anyVisible) {
            Text("No results", color = pal.muted, fontSize = 15.sp,
                textAlign = TextAlign.Center,
                modifier = Modifier.fillMaxWidth().padding(vertical = 40.dp))
        }
        if (query.isEmpty()) {
            val version = try {
                c.packageManager.getPackageInfo(c.packageName, 0).versionName
            } catch (_: Exception) { "" }
            Text("MiraHz Configuration • v$version", color = pal.muted,
                fontSize = 13.sp, textAlign = TextAlign.Center,
                modifier = Modifier.fillMaxWidth().padding(top = 8.dp))
        }
        // End breathing space. In the tab host this is 132dp
        // (0.12.12 floating dock: content scrolls behind the
        // pill, last item must clear it); standalone Settings
        // keeps the small 16dp.
        Spacer(Modifier.height(bottomContentPadding))
    }

    // ---------- sheets ----------
    when (sheet) {
        "engine" -> MiraChoiceSheet("Active Engine",
            "One detection permission + one writing permission is enough to run " +
                "MiraHz. Best battery: Accessibility detection + Modify writing.",
            listOf(
                Triple("detection", "Detection engine",
                    "Which app is in front: Accessibility or Usage Access"),
                Triple("writing", "Writing engine",
                    "How rates are written: Modify, Wireless or Shizuku")
            ), "", onDismiss = { sheet = null }) { pick ->
            sheet = pick
        }
        "detection" -> EngineChoiceSheet(true, onDismiss = { sheet = null },
            onOpenPermissions = { sheet = null; onOpenPermissions() },
            onDone = { bump() })
        "writing" -> EngineChoiceSheet(false, onDismiss = { sheet = null },
            onOpenPermissions = { sheet = null; onOpenPermissions() },
            onDone = { bump() })
        "refresh" -> MiraChoiceSheet("Refresh method",
            "If the app is not working, you can try another refresh method.",
            listOf(
                Triple("AUTO", "Auto (detects phone)",
                    "Brand detection: Samsung / Xiaomi / Vivo / Forced on ColorOS / AOSP"),
                Triple("SAMSUNG", "Samsung", "Samsung peak/min refresh rate keys"),
                Triple("FORCED", "Forced",
                    "Forced mode with oneplus_screen_refresh_rate (OPPO/OnePlus/realme)"),
                Triple("AOSP", "AOSP", "Standard Android peak/min/user refresh rate keys"),
                Triple("VIVO", "Vivo", "Vivo/iQOO vivo_screen_refresh_rate key"),
                Triple("XIAOMI", "Xiaomi",
                    "Xiaomi/Redmi/POCO (HyperOS/MIUI) peak/min/user + miui key")
            ), Prefs.stringSafe(ui, "overrideRefreshMode", "AUTO") ?: "AUTO",
            onDismiss = { sheet = null }) { pick ->
            ui.edit().putString("overrideRefreshMode", pick).apply()
            sheet = null; bump(); Engine.refresh(c)
            EventLog.log(c, "I", "Settings", "Refresh method $pick")
            UiKit.pill(c, "Refresh method: $pick applied")
        }
        "batteryLevel" -> MiraChoiceSheet("Battery threshold",
            "Below this level, refresh rate is set to 60Hz globally.",
            listOf("5", "10", "15", "20", "25", "30", "45", "50", "55", "60",
                "65", "70", "75", "80", "85", "90").map { Triple(it, "$it%", null) },
            Prefs.stringSafe(ui, "batteryLevel", "15") ?: "15",
            onDismiss = { sheet = null }) { pick ->
            ui.edit().putString("batteryLevel", pick)
                .putBoolean("batteryEnabled", true).apply()
            sheet = null; bump(); Engine.refresh(c)
            UiKit.pill(c, "Battery threshold $pick% applied")
        }
        "overlayEngine" -> MiraChoiceSheet("Overlay engine",
            "Panel = SurfaceFlinger latency, Live = frame estimate",
            listOf(
                Triple("panel", "Panel mode",
                    "SurfaceFlinger latency (Shizuku/Wireless shell)"),
                Triple("live", "Live estimate", "Frame timing estimate, no shell needed"),
                Triple("auto", "Auto", "Panel when shell is ready, otherwise Live")
            ), Prefs.stringSafe(ui, "dr_overlay_engine", "panel") ?: "panel",
            onDismiss = { sheet = null }) { pick ->
            ui.edit().putString("dr_overlay_engine", pick)
                .putString("dr_overlay_active", pick).apply()
            sheet = null; bump(); ddRestartOverlay(c)
            UiKit.pill(c, when (pick) {
                "live" -> "Live estimate applied"
                "auto" -> "Auto overlay applied"
                else -> "Panel mode applied"
            })
        }
        "rules" -> DdRulesSheet(pal, onDismiss = { sheet = null },
            openSub = { sheet = it }, bump = { bump() })
        "schedRate" -> MiraChoiceSheet("Schedule rate", null,
            listOf("60", "90", "120").map { Triple(it, "${it}Hz", null) },
            Prefs.nearestValidHz(Prefs.intSafe(Prefs.rules(c), "sched_hz", 60)).let { if (it == 0) 60 else it }.toString(),
            onDismiss = { sheet = "rules" }) { pick ->
            Prefs.rules(c).edit().putInt("sched_hz", pick.toInt()).apply()
            Engine.refresh(c); bump(); UiKit.pill(c, "Schedule rate ${pick}Hz saved")
            sheet = "rules"
        }
        "powerThresh" -> MiraChoiceSheet("Power saver threshold", null,
            listOf("5", "10", "15", "20", "25", "30", "40", "50")
                .map { Triple(it, "$it%", null) },
            Prefs.intSafe(Prefs.rules(c), "power_thresh", 20).toString(),
            onDismiss = { sheet = "rules" }) { pick ->
            Prefs.rules(c).edit().putInt("power_thresh", pick.toInt()).apply()
            Engine.refresh(c); bump()
            UiKit.pill(c, "Power saver threshold $pick% applied")
            sheet = "rules"
        }
        "powerRate" -> MiraChoiceSheet("Power saver rate", null,
            listOf("60", "90", "120").map { Triple(it, "${it}Hz", null) },
            Prefs.nearestValidHz(Prefs.intSafe(Prefs.rules(c), "power_hz", 60)).let { if (it == 0) 60 else it }.toString(),
            onDismiss = { sheet = "rules" }) { pick ->
            Prefs.rules(c).edit().putInt("power_hz", pick.toInt()).apply()
            Engine.refresh(c); bump(); UiKit.pill(c, "Power saver rate ${pick}Hz saved")
            sheet = "rules"
        }
        "appearance" -> DdAppearanceSheet(pal, tick,
            onDismiss = { sheet = null },
            openColour = { sheet = "colour" },
            bump = { bump() },
            applyAppearance = { applyAppearance(it) })
        "colour" -> ColourPickerSheet(UiKit.accent(c), "Custom accent colour",
            onDismiss = { sheet = "appearance" }) { color ->
            ui.edit().putString("dr_accent", "custom")
                .putInt("dr_accent_custom", color)
                .putBoolean("dr_dynamic", false).apply()
            sheet = "appearance"
            applyAppearance("Accent ${ddHex(color)} applied")
        }
        "backup" -> BackupChoiceSheet { sheet = null }
        "reset" -> MiraChoiceSheet("Reset values",
            "Choose what to reset to Auto. This cannot be undone.",
            listOf(
                Triple("apps", "Applications", "Clear every per-app refresh rate"),
                Triple("categories", "Categories", "Clear every category refresh rate")
            ), "", onDismiss = { sheet = null }) { pick ->
            sheet = if (pick == "apps") "resetApps" else "resetCats"
        }
        "resetApps" -> MiraConfirmSheet("Reset Applications?",
            "All Applications values return to Auto.", "Reset Applications",
            onDismiss = { sheet = null }) {
            Prefs.user(c).edit().clear().apply()
            sheet = null; bump(); Engine.refresh(c)
            EventLog.log(c, "I", "Settings", "Values reset: Applications")
            UiKit.pill(c, "Values reset")
        }
        "resetCats" -> MiraConfirmSheet("Reset Categories?",
            "All Categories values return to Auto.", "Reset Categories",
            onDismiss = { sheet = null }) {
            Prefs.cat(c).edit().clear().apply()
            sheet = null; bump(); Engine.refresh(c)
            EventLog.log(c, "I", "Settings", "Values reset: Categories")
            UiKit.pill(c, "Values reset")
        }
    }
}

// ---------- schedules + power saver sheet ----------

@Composable
private fun DdRulesSheet(pal: DdPalette, onDismiss: () -> Unit,
                         openSub: (String) -> Unit, bump: () -> Unit) {
    val c = LocalContext.current
    val activity = c.ddActivity()
    val rules = Prefs.rules(c)
    var tick by remember { mutableIntStateOf(0) }
    fun timeLabel(min: Int) = String.format(Locale.US, "%02d:%02d", min / 60, min % 60)
    MiraBottomSheet("Schedules and power saver",
        "60Hz at night, low battery rule. Rules override app values while active.",
        onDismiss) {
        @Composable
        fun switchRow(label: String, sub: String, key: String) {
            val on = Prefs.boolSafe(rules, key, false)
            Row(Modifier.fillMaxWidth().padding(top = 10.dp).heightIn(min = 64.dp)
                .clip(RoundedCornerShape(22.dp)).background(pal.cardInner)
                .miraClickable {
                    rules.edit().putBoolean(key, !on).apply(); tick++; bump()
                    Engine.refresh(c)
                    EventLog.log(c, "I", "Rules", "$key=${!on}")
                    UiKit.pill(c, "$label ${if (!on) "applied" else "off"}")
                }.padding(horizontal = 18.dp, vertical = 14.dp),
                verticalAlignment = Alignment.CenterVertically) {
                Column(Modifier.weight(1f)) {
                    Text(label, color = pal.text, fontSize = 16.sp,
                        fontWeight = FontWeight.Bold)
                    Text(sub, color = pal.muted, fontSize = 13.sp)
                }
                DdSwitch(on, true, pal) { nv ->
                    rules.edit().putBoolean(key, nv).apply(); tick++; bump()
                    Engine.refresh(c)
                    EventLog.log(c, "I", "Rules", "$key=$nv")
                    UiKit.pill(c, "$label ${if (nv) "applied" else "off"}")
                }
            }
        }
        switchRow("Time schedule", "Apply a fixed rate during set hours", "sched_on")
        DdOptionRow("Start time", timeLabel(Prefs.intSafe(rules, "sched_start", 1320)),
            false, pal) {
            val cur = Prefs.intSafe(rules, "sched_start", 1320)
            if (activity != null) {
                val picker = TimePickerDialog(activity, { _, h, m ->
                    try { UiKit.vibrate(c) } catch (_: Exception) {}
                    rules.edit().putInt("sched_start", h * 60 + m).apply()
                    tick++; bump(); Engine.refresh(c)
                    UiKit.pill(c, "Schedule start ${timeLabel(h * 60 + m)} applied")
                }, cur / 60, cur % 60, true)
                picker.setOnCancelListener {
                    try { UiKit.vibrate(c) } catch (_: Exception) {}
                }
                // 0.12.14: picker window votes like the activity.
                WindowRate.applyToWindow(c, picker.window)
                picker.show()
            }
        }
        DdOptionRow("End time", timeLabel(Prefs.intSafe(rules, "sched_end", 420)),
            false, pal) {
            val cur = Prefs.intSafe(rules, "sched_end", 420)
            if (activity != null) {
                val picker = TimePickerDialog(activity, { _, h, m ->
                    try { UiKit.vibrate(c) } catch (_: Exception) {}
                    rules.edit().putInt("sched_end", h * 60 + m).apply()
                    tick++; bump(); Engine.refresh(c)
                    UiKit.pill(c, "Schedule end ${timeLabel(h * 60 + m)} applied")
                }, cur / 60, cur % 60, true)
                picker.setOnCancelListener {
                    try { UiKit.vibrate(c) } catch (_: Exception) {}
                }
                // 0.12.14: picker window votes like the activity.
                WindowRate.applyToWindow(c, picker.window)
                picker.show()
            }
        }
        DdOptionRow("Schedule rate", "${Prefs.nearestValidHz(Prefs.intSafe(rules, "sched_hz", 60)).let { if (it == 0) 60 else it }}Hz",
            false, pal) { openSub("schedRate") }
        switchRow("Power saver", "Apply a fixed rate at low battery", "power_on")
        DdOptionRow("Power saver threshold",
            "${Prefs.intSafe(rules, "power_thresh", 20)}%", false, pal) {
            openSub("powerThresh")
        }
        DdOptionRow("Power saver rate", "${Prefs.nearestValidHz(Prefs.intSafe(rules, "power_hz", 60)).let { if (it == 0) 60 else it }}Hz",
            false, pal) { openSub("powerRate") }
        // tick read keeps switch/value rows fresh after edits
        if (tick < 0) Text("")
    }
}

// ---------- appearance sheet ----------

@Composable
private fun DdSegment(options: List<Pair<String, String>>, current: String,
                      pal: DdPalette, onPick: (String) -> Unit) {
    Row(Modifier.fillMaxWidth().padding(top = 8.dp),
        horizontalArrangement = Arrangement.spacedBy(8.dp)) {
        for ((value, label) in options) {
            val on = value == current
            Box(Modifier.weight(1f).heightIn(min = 52.dp)
                .clip(RoundedCornerShape(999.dp))
                .background(if (on) pal.accentC else pal.cardInner)
                .semantics { this.selected = on; role = Role.Tab }
                .miraClickable { onPick(value) }.padding(vertical = 14.dp),
                contentAlignment = Alignment.Center) {
                Text(label, fontSize = 14.sp,
                    fontWeight = if (on) FontWeight.Bold else FontWeight.Normal,
                    color = if (on) pal.onAccent else pal.text)
            }
        }
    }
}

@Composable
private fun DdAppearanceSheet(pal: DdPalette, tickIn: Int,
                              onDismiss: () -> Unit, openColour: () -> Unit,
                              bump: () -> Unit,
                              applyAppearance: (String) -> Unit) {
    val c = LocalContext.current
    val ui = Prefs.ui(c)
    var localTick by remember { mutableIntStateOf(0) }
    fun refresh() { localTick++; bump() }
    MiraBottomSheet("Appearance", null, onDismiss) {
        Text("Theme", color = pal.text, fontSize = 16.sp, fontWeight = FontWeight.Bold,
            modifier = Modifier.padding(top = 8.dp))
        Text("Visual interface style", color = pal.muted, fontSize = 13.sp)
        DdSegment(listOf("light" to "Light", "dark" to "Dark", "system" to "System"),
            UiKit.themeMode(c), pal) { value ->
            ui.edit().putString("dr_theme", value)
                .putString("appearance_mode", value).apply()
            refresh()
            applyAppearance("Theme: ${value.replaceFirstChar { it.uppercase() }} applied")
        }

        Text("Accent color", color = pal.text, fontSize = 16.sp,
            fontWeight = FontWeight.Bold, modifier = Modifier.padding(top = 20.dp))
        Text("Pick a color for buttons, switches and highlights. " +
            "Choosing one turns off Dynamic Colors.",
            color = pal.muted, fontSize = 13.sp)
        // Accent options are never greyed, even when Dynamic is on;
        // picking one turns Dynamic off. Lime/blue save exact colours.
        val accents = listOf(
            "lime" to 0xFFABFF19.toInt(), "blue" to 0xFF0042FF.toInt(),
            "teal" to 0xFF009688.toInt(), "purple" to 0xFF7C4DFF.toInt(),
            "pink" to 0xFFFF4081.toInt(), "orange" to 0xFFFF6D00.toInt()
        )
        val currentAccent = Prefs.stringSafe(ui, "dr_accent", "lime") ?: "lime"
        // Scrollable swatch row: custom + never clips off-screen (bug 37).
        Row(Modifier.fillMaxWidth().padding(top = 12.dp)
            .horizontalScroll(rememberScrollState()),
            horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            for ((value, color) in accents) {
                val on = value == currentAccent
                Box(Modifier.size(48.dp).clip(CircleShape).background(Color(color))
                    .then(if (on) Modifier.border(3.dp, pal.text, CircleShape)
                          else Modifier.border(1.dp, pal.outline, CircleShape))
                    .miraClickable {
                        ui.edit().putString("dr_accent", value)
                            .putBoolean("dr_dynamic", false)
                            .putInt("dr_accent_custom", color).apply()
                        refresh()
                        applyAppearance(
                            "Accent applied: ${value.replaceFirstChar { it.uppercase() }}")
                    }
                    .semantics {
                        contentDescription = "Accent $value ${ddHex(color)}"
                        this.selected = on; role = Role.RadioButton
                    }, contentAlignment = Alignment.Center) {
                    // Check glyph contrasts the swatch itself (bug 34):
                    // dark on lime, white on blue, never white-on-lime.
                    if (on) Text("✓", color = Color(ddOnColor(color)),
                        fontSize = 18.sp, fontWeight = FontWeight.Bold)
                }
            }
            Box(Modifier.size(48.dp).clip(CircleShape).background(pal.cardInner)
                .border(if (currentAccent == "custom") 3.dp else 1.dp,
                    if (currentAccent == "custom") pal.text else pal.outline,
                    CircleShape)
                .miraClickable { openColour() }
                .semantics {
                    contentDescription = "Custom accent colour"
                    this.selected = currentAccent == "custom"
                    role = Role.RadioButton
                },
                contentAlignment = Alignment.Center) {
                Text("+", color = pal.accentReadable, fontSize = 22.sp,
                    fontWeight = FontWeight.Bold)
            }
        }

        Text("Grid Density", color = pal.text, fontSize = 16.sp,
            fontWeight = FontWeight.Bold, modifier = Modifier.padding(top = 20.dp))
        Text("How many apps fit in a row of the grid", color = pal.muted, fontSize = 13.sp)
        DdSegment(listOf("compact" to "Compact", "default" to "Default",
            "large" to "Large"),
            Prefs.stringSafe(ui, "dr_grid_density", "default") ?: "default", pal) { value ->
            ui.edit().putString("dr_grid_density", value).apply(); refresh()
            UiKit.pill(c,
                "Grid density: ${value.replaceFirstChar { it.uppercase() }} applied")
        }

        Text("Animation Intensity", color = pal.text, fontSize = 16.sp,
            fontWeight = FontWeight.Bold, modifier = Modifier.padding(top = 20.dp))
        Text("Control navigation animations and transitions", color = pal.muted,
            fontSize = 13.sp)
        DdSegment(listOf("low" to "Low", "medium" to "Medium", "high" to "High"),
            Prefs.stringSafe(ui, "dr_animation", "medium") ?: "medium", pal) { value ->
            ui.edit().putString("dr_animation", value).apply(); refresh()
            UiKit.pill(c,
                "Animation intensity: ${value.replaceFirstChar { it.uppercase() }} applied")
        }

        @Composable
        fun appSwitch(title: String, sub: String, key: String, def: Boolean,
                      label: String, alpha: Float = 1f, enabled: Boolean = true,
                      onChange: ((Boolean) -> Unit)? = null) {
            val on = Prefs.boolSafe(ui, key, def)
            fun set(nv: Boolean) {
                ui.edit().putBoolean(key, nv).apply(); refresh()
                EventLog.log(c, "I", "Appearance", "$key=$nv")
                if (onChange != null) onChange(nv)
                else UiKit.pill(c, "$label ${if (nv) "applied" else "off"}")
            }
            Row(Modifier.fillMaxWidth().padding(top = 14.dp).heightIn(min = 56.dp)
                .alpha(alpha).clip(RoundedCornerShape(22.dp)).background(pal.cardInner)
                .miraClickable(enabled = enabled) { set(!on) }
                .padding(horizontal = 18.dp, vertical = 12.dp),
                verticalAlignment = Alignment.CenterVertically) {
                Column(Modifier.weight(1f)) {
                    Text(title, color = pal.text, fontSize = 16.sp,
                        fontWeight = FontWeight.Bold)
                    Text(sub, color = pal.muted, fontSize = 13.sp)
                }
                DdSwitch(on, enabled, pal) { set(it) }
            }
        }
        appSwitch("Animations & effects", "Colored shadows and transitions",
            "dr_motion_fx", true, "Motion effects")

        Text("Shadow intensity", color = pal.text, fontSize = 16.sp,
            fontWeight = FontWeight.Bold, modifier = Modifier.padding(top = 20.dp))
        Text("Colored glow under cards and buttons", color = pal.muted, fontSize = 13.sp)
        DdSegment(listOf("off" to "Off", "subtle" to "Subtle",
            "strong" to "Strong", "glow" to "Glow"),
            Prefs.stringSafe(ui, "dr_shadow_level", "subtle") ?: "subtle", pal) { value ->
            ui.edit().putString("dr_shadow_level", value).apply(); refresh()
            UiKit.pill(c,
                "Shadow intensity: ${value.replaceFirstChar { it.uppercase() }} applied")
        }

        appSwitch("Ripple effects", "Accent ripple on tapped buttons",
            "dr_ripple_fx", true, "Ripple effects")
        appSwitch("Click vibrations",
            "Vibrate on every tap and slider step",
            "dr_haptic_fx", false, "Vibration") { on ->
            UiKit.pill(c, "Vibration ${if (on) "applied" else "off"}")
        }

        var strength by rememberSaveable { mutableIntStateOf(
            Prefs.intSafe(ui, "dr_haptic_strength", 25).coerceIn(0, 100)) }
        Row(Modifier.fillMaxWidth().padding(top = 16.dp),
            verticalAlignment = Alignment.CenterVertically) {
            Text("Vibration strength", color = pal.text, fontSize = 16.sp,
                fontWeight = FontWeight.Bold, modifier = Modifier.weight(1f))
            Text("$strength%", color = pal.muted, fontSize = 14.sp,
                fontWeight = FontWeight.Bold)
        }
        DdSlider(strength.toFloat(), 0f..100f, pal, label = "Vibration strength", valueLabel = { "${it.roundToInt()}%" },
            onValueChange = {
                strength = it.roundToInt()
                // Live save so slider ticks use the new strength while
                // dragging, not the old saved one (0.12.6 Chowkidar F5).
                ui.edit().putInt("dr_haptic_strength", strength).apply()
            },
            onFinished = {
                ui.edit().putInt("dr_haptic_strength", strength).apply()
                if (Prefs.boolSafe(ui, "dr_haptic_fx", false) && strength > 0) {
                    try { UiKit.vibrateForced(c, strength) } catch (_: Exception) {}
                }
                UiKit.pill(c, "Vibration strength $strength% applied")
            })

        // AMOLED only in Dark (System follows the phone): in Light the
        // row is greyed and truly not clickable. A saved ON stays saved
        // and applies again when Dark is picked; it never forces Light dark.
        val isDarkTheme = UiKit.isDark(c)
        appSwitch("AMOLED Mode",
            if (isDarkTheme) "Pure black background"
            else "Pure black background (dark mode only)",
            "dr_amoled", false, "AMOLED Mode",
            alpha = if (isDarkTheme) 1f else 0.55f,
            enabled = isDarkTheme) { on ->
            applyAppearance("AMOLED Mode ${if (on) "applied" else "off"}")
        }
        appSwitch("Dynamic Colors", "Material You integration",
            "dr_dynamic", false, "Dynamic colours") { on ->
            if (on && Build.VERSION.SDK_INT < 31) {
                ui.edit().putBoolean("dr_dynamic", false).apply(); refresh()
                UiKit.pill(c, "Dynamic colors need Android 12 or newer. " +
                    "The olive palette stays active.")
            } else {
                EventLog.log(c, "I", "Appearance",
                    if (on) "Dynamic colors ON (saved accent overridden)"
                    else "Dynamic colors OFF (saved accent restored)")
                applyAppearance(
                    if (on) "Dynamic colours applied" else "Dynamic colours off")
            }
        }

        if (localTick < 0 || tickIn < 0) Text("")
    }
}

// ---------- animation scale card (theme-matched in Light/Dark/AMOLED) ----------

@Composable
private fun DdAnimScaleCard(pal: DdPalette, tickIn: Int, bump: () -> Unit) {
    val c = LocalContext.current
    val activity = c.ddActivity()
    val ui = Prefs.ui(c)
    // Unapplied values survive rotation/process death (bug 47).
    var advanced by rememberSaveable { mutableStateOf(Prefs.intSafe(ui, "dr_anim_mode", 0) == 1) }
    var simpleH by rememberSaveable { mutableIntStateOf(
        Prefs.intSafe(ui, "dr_anim_w", 100).coerceIn(0, 200)) }
    var wH by rememberSaveable { mutableIntStateOf(Prefs.intSafe(ui, "dr_anim_w", 100).coerceIn(0, 200)) }
    var tH by rememberSaveable { mutableIntStateOf(Prefs.intSafe(ui, "dr_anim_t", 100).coerceIn(0, 200)) }
    var aH by rememberSaveable { mutableIntStateOf(Prefs.intSafe(ui, "dr_anim_a", 100).coerceIn(0, 200)) }
    var localTick by remember { mutableIntStateOf(0) }
    fun fmt(v: Float) = String.format(Locale.US, "%.2f", v)
    val current = try {
        Settings.Global.getFloat(c.contentResolver,
            Settings.Global.WINDOW_ANIMATION_SCALE, 1f)
    } catch (_: Exception) { 1f }

    fun applyScale(w: Int, t: Int, an: Int) {
        Thread {
            val getCmd = "settings get global window_animation_scale; " +
                "settings get global transition_animation_scale; " +
                "settings get global animator_duration_scale"
            val before = Writers.shell(c, getCmd)
            if (before == null) {
                EventLog.log(c, "E", "AnimScale",
                    "Animation scale failed: Wireless not connected and " +
                        "Shizuku not authorized (capture null)")
                activity?.runOnUiThread {
                    UiKit.pill(c,
                        "Animation scale failed: connect Wireless or authorize Shizuku")
                }
                return@Thread
            }
            val nums = Regex("-?\\d+(\\.\\d+)?").findAll(before.out ?: "")
                .map { it.value.toFloat() }.toList()
            val target = listOf(w / 100f, t / 100f, an / 100f)
            if (nums.size >= 3 &&
                nums.take(3).zip(target).all { (x, y) -> abs(x - y) < 0.005f }) {
                ui.edit().putInt("dr_anim_w", w).putInt("dr_anim_t", t)
                    .putInt("dr_anim_a", an).putBoolean("dr_anim_applied", true).apply()
                EventLog.log(c, "I", "AnimScale",
                    "Animation scale already applied (same value, shell write skipped)")
                activity?.runOnUiThread {
                    localTick++; bump()
                    UiKit.pill(c, "Animation scale already applied")
                }
                return@Thread
            }
            if (nums.size >= 3 && !ui.contains("dr_anim_orig_w")) {
                ui.edit().putString("dr_anim_orig_w", fmt(nums[0]))
                    .putString("dr_anim_orig_t", fmt(nums[1]))
                    .putString("dr_anim_orig_a", fmt(nums[2])).apply()
            }
            val putCmd = "settings put global window_animation_scale ${fmt(target[0])}; " +
                "settings put global transition_animation_scale ${fmt(target[1])}; " +
                "settings put global animator_duration_scale ${fmt(target[2])}; $getCmd"
            val result = Writers.shell(c, putCmd)
            val back = if (result == null) emptyList()
                else Regex("-?\\d+(\\.\\d+)?").findAll(result.out ?: "")
                    .map { it.value.toFloat() }.toList()
            val ok = back.size >= 3 &&
                back.takeLast(3).zip(target).all { (x, y) -> abs(x - y) < 0.005f }
            if (ok) {
                ui.edit().putInt("dr_anim_w", w).putInt("dr_anim_t", t)
                    .putInt("dr_anim_a", an).putBoolean("dr_anim_applied", true).apply()
                EventLog.log(c, "I", "AnimScale",
                    "Animation scale applied w=${fmt(target[0])} t=${fmt(target[1])} " +
                        "a=${fmt(target[2])} readback=$back")
                activity?.runOnUiThread {
                    localTick++; bump()
                    UiKit.pill(c, "Animation scale ${fmt(target[0])}x applied")
                }
            } else {
                EventLog.log(c, "E", "AnimScale",
                    "Animation scale failed: shell/readback " +
                        "capture=${result?.out} err=${result?.err}")
                activity?.runOnUiThread {
                    localTick++; bump()
                    UiKit.pill(c, "Animation scale failed. See Diagnostics")
                }
            }
        }.start()
    }

    Column(Modifier.fillMaxWidth().padding(bottom = 10.dp)
        .clip(RoundedCornerShape(28.dp)).background(pal.cardInner).padding(20.dp)) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Column(Modifier.weight(1f)) {
                Text("Current scale", color = pal.muted, fontSize = 13.sp)
                Text("${fmt(current)}x", color = pal.text, fontSize = 22.sp,
                    fontWeight = FontWeight.Bold)
            }
            Box(Modifier.clip(RoundedCornerShape(999.dp)).background(pal.sage)
                .padding(horizontal = 14.dp, vertical = 8.dp)) {
                Text(when {
                    abs(current - 1f) < 0.005f -> "Default speed"
                    current < 1f -> "Faster than default"
                    else -> "Slower than default"
                }, color = pal.text, fontSize = 13.sp, fontWeight = FontWeight.Bold)
            }
        }
        // Simple / Advanced chips: accent fill + onAccent text when
        // selected (never white-on-lime), card otherwise (bug 34;
        // 0.12.5 the card itself is cardInner inside the section).
        Row(Modifier.fillMaxWidth().padding(top = 16.dp),
            horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            for ((adv, label) in listOf(false to "Simple Mode", true to "Advanced")) {
                val on = advanced == adv
                Box(Modifier.weight(1f).heightIn(min = 52.dp)
                    .clip(RoundedCornerShape(999.dp))
                    .background(if (on) pal.accentC else pal.card)
                    .border(1.dp, pal.outline, RoundedCornerShape(999.dp))
                    .semantics { this.selected = on; role = Role.Tab }
                    .miraClickable {
                        advanced = adv
                        ui.edit().putInt("dr_anim_mode", if (adv) 1 else 0).apply()
                        UiKit.pill(c, if (adv) "Advanced animation scale"
                            else "Simple Mode")
                    }.padding(vertical = 14.dp), contentAlignment = Alignment.Center) {
                    Text(label, fontSize = 15.sp,
                        fontWeight = if (on) FontWeight.Bold else FontWeight.Normal,
                        color = if (on) pal.onAccent else pal.text)
                }
            }
        }

        @Composable
        fun lane(label: String, hundredths: Int, set: (Int) -> Unit) {
            Text(label, color = pal.text, fontSize = 15.sp,
                fontWeight = FontWeight.Bold, modifier = Modifier.padding(top = 16.dp))
            // 0.11.7: slider full-width on its own row (Value Bubble
            // photo); -/+ and value field in a compact row below.
            DdSlider(hundredths.toFloat(), 0f..200f, pal, label = label,
                valueLabel = { fmt(it / 100f) + "x" },
                onValueChange = { set(it.roundToInt().coerceIn(0, 200)) },
                onFinished = {
                    UiKit.pill(c, "$label ${fmt(hundredths / 100f)}x - tap Apply")
                })
            Row(verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                Box(Modifier.size(48.dp).clip(CircleShape).background(pal.card)
                    .border(1.dp, pal.outline, CircleShape)
                    .semantics { contentDescription = "Decrease $label" }
                    .miraClickable { set((hundredths - 1).coerceIn(0, 200)) },
                    contentAlignment = Alignment.Center) {
                    Text("-", color = pal.accentReadable, fontSize = 20.sp,
                        fontWeight = FontWeight.Bold)
                }
                Box(Modifier.size(48.dp).clip(CircleShape).background(pal.card)
                    .border(1.dp, pal.outline, CircleShape)
                    .semantics { contentDescription = "Increase $label" }
                    .miraClickable { set((hundredths + 1).coerceIn(0, 200)) },
                    contentAlignment = Alignment.Center) {
                    Text("+", color = pal.accentReadable, fontSize = 20.sp,
                        fontWeight = FontWeight.Bold)
                }
                var text by rememberSaveable(label) {
                    mutableStateOf(fmt(hundredths / 100f))
                }
                var focused by remember { mutableStateOf(false) }
                LaunchedEffect(hundredths, focused) {
                    if (!focused) text = fmt(hundredths / 100f)
                }
                Box(Modifier.width(92.dp).height(52.dp)
                    .clip(RoundedCornerShape(999.dp)).background(pal.card)
                    .border(1.dp, pal.outline, RoundedCornerShape(999.dp)),
                    contentAlignment = Alignment.Center) {
                    BasicTextField(text, { raw ->
                        val cleaned = raw.filter { it.isDigit() || it == '.' }
                            .take(5)
                        text = cleaned
                        if (cleaned.matches(Regex("\\d+(\\.\\d+)?"))) {
                            cleaned.toFloatOrNull()?.let {
                                set((it * 100).roundToInt().coerceIn(0, 200))
                            }
                        }
                    }, singleLine = true,
                        textStyle = TextStyle(color = pal.text,
                            fontSize = 15.sp, fontFamily = MiraFont, textAlign = TextAlign.Center),
                        cursorBrush = SolidColor(pal.accentReadable),
                        keyboardOptions = KeyboardOptions(
                            keyboardType = KeyboardType.Decimal),
                        modifier = Modifier.fillMaxWidth()
                            .heightIn(min = 52.dp).miraTapHapticObserve()
                            .semantics { contentDescription = "$label value" }
                            .miraNoAutofocus { focused = it },
                        decorationBox = { inner ->
                            Box(Modifier.fillMaxWidth()
                                .padding(horizontal = 8.dp),
                                contentAlignment = Alignment.Center) {
                                inner()
                            }
                        })
                }
                Text(fmt(hundredths / 100f) + "x", color = pal.muted,
                    fontSize = 14.sp, fontWeight = FontWeight.Bold)
            }
        }
        if (!advanced) {
            lane("Animation scale (applies to all)", simpleH) { simpleH = it }
        } else {
            lane("Window", wH) { wH = it }
            lane("Transition", tH) { tH = it }
            lane("Animator", aH) { aH = it }
        }

        fun preset(hundredths: Int, label: String) {
            simpleH = hundredths; wH = hundredths; tH = hundredths; aH = hundredths
            UiKit.pill(c, "$label selected - tap Apply")
        }
        Row(Modifier.fillMaxWidth().padding(top = 18.dp),
            horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            for ((h, label) in listOf(25 to "Fast 0.25x", 50 to "Smooth 0.5x",
                100 to "Normal 1.0x")) {
                val on = simpleH == h && wH == h && tH == h && aH == h
                Box(Modifier.weight(1f).heightIn(min = 52.dp)
                    .clip(RoundedCornerShape(999.dp))
                    .background(if (on) pal.accentC else pal.card)
                    .border(1.dp, pal.outline, RoundedCornerShape(999.dp))
                    .semantics { this.selected = on; role = Role.RadioButton }
                    .miraClickable { preset(h, label) }.padding(vertical = 14.dp),
                    contentAlignment = Alignment.Center) {
                    Text(label, color = if (on) pal.onAccent else pal.text,
                        fontSize = 14.sp, fontWeight = FontWeight.Bold)
                }
            }
        }
        Row(Modifier.fillMaxWidth().padding(top = 12.dp),
            horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            Box(Modifier.weight(1f).heightIn(min = 56.dp)
                .clip(RoundedCornerShape(999.dp)).background(pal.accentC)
                .miraClickable {
                    if (advanced) applyScale(wH, tH, aH)
                    else applyScale(simpleH, simpleH, simpleH)
                }.padding(vertical = 16.dp), contentAlignment = Alignment.Center) {
                Text("Apply", color = pal.onAccent, fontSize = 16.sp,
                    fontWeight = FontWeight.Bold)
            }
            Box(Modifier.weight(1f).heightIn(min = 56.dp)
                .clip(RoundedCornerShape(999.dp)).background(pal.card)
                .border(1.dp, pal.outline, RoundedCornerShape(999.dp))
                .miraClickable {
                    preset(100, "Normal 1.0x"); applyScale(100, 100, 100)
                }.padding(vertical = 16.dp), contentAlignment = Alignment.Center) {
                Text("Reset", color = pal.text, fontSize = 16.sp,
                    fontWeight = FontWeight.Bold)
            }
        }
        Text("Uses Wireless when connected, else Shizuku. " +
            "Your scale stays even with Service OFF.",
            color = pal.muted, fontSize = 13.sp,
            modifier = Modifier.padding(top = 14.dp))
        if (localTick < 0 || tickIn < 0) Text("")
    }
}
