package com.rrs.dravion.compose

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.os.Build
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ColorFilter
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import com.rrs.dravion.Engine
import com.rrs.dravion.EventLog
import com.rrs.dravion.Prefs
import com.rrs.dravion.RateWriter
import com.rrs.dravion.WindowRate
import com.rrs.dravion.R
import com.rrs.dravion.Writers
import com.rrs.dravion.services.DravionAccessibilityService
import com.rrs.dravion.ui.SelfCheck
import com.rrs.dravion.ui.UiKit
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

/** Diagnostics export request code; DiagnosticsActivity handles the result. */
const val DIAG_REQ_EXPORT = 7103

private data class DdEntry(val idx: Int, val time: String, val level: String,
                           val tag: String, val msg: String, val raw: String)

private data class DdGroup(val first: DdEntry, val times: List<String>)

private data class DdSnapshot(
    val entries: List<DdEntry> = emptyList(),
    val info: List<Pair<String, String>> = emptyList(),
    val crashPending: Boolean = false,
    val crashInfo: String = "",
    val crashMeta: String = ""
)

private fun ddParseLog(raw: String): List<DdEntry> {
    val out = ArrayList<DdEntry>()
    var idx = 0
    for (line in raw.lineSequence()) {
        if (line.isBlank()) continue
        // 0.12.3 lines: "yyyy-MM-dd HH:mm:ss I Tag msg".
        // Older lines: "HH:mm:ss I Tag msg". Both must parse;
        // anything else stays a plain Log entry, never a crash.
        val p = line.split(" ", limit = 5)
        if (p.size == 5 && p[0].length == 10 && p[0][4] == '-'
            && p[2] in setOf("I", "W", "E"))
            out.add(DdEntry(idx, p[0] + " " + p[1], p[2], p[3], p[4], line))
        else {
            val q = line.split(" ", limit = 4)
            if (q.size == 4 && q[1] in setOf("I", "W", "E"))
                out.add(DdEntry(idx, q[0], q[1], q[2], q[3], line))
            else out.add(DdEntry(idx, "", "I", "Log", line, line))
        }
        idx++
    }
    return out
}

private fun ddHzLabel(hz: Int): String = if (hz <= 0) "Auto" else "${hz}Hz"

private fun ddClock(ms: Long): String =
    if (ms <= 0L) "never" else
        SimpleDateFormat("HH:mm:ss", Locale.US).format(Date(ms))

/** Full old info card, built off the main thread with the log snapshot. */
private fun ddInfoRows(c: Context, entries: List<DdEntry>): List<Pair<String, String>> {
    val diag = Prefs.diag(c)
    val fg = Engine.foregroundPkg.ifEmpty { Prefs.stringSafe(diag, "fg", "") ?: "" }
    val detection = ddDetectionChoice(c)
    val writerChoice = ddWriterChoice(c)
    val writerReady = Writers.writerReady(c)
    val bound = DravionAccessibilityService.instance != null
    val method = Prefs.stringSafe(Prefs.ui(c), "overrideRefreshMode", "AUTO") ?: "AUTO"
    val brand = (Build.MANUFACTURER + " " + Build.BRAND).lowercase(Locale.US)
    val autoName = when {
        brand.contains("samsung") -> "Samsung"
        brand.contains("vivo") || brand.contains("iqoo") -> "Vivo"
        brand.contains("oneplus") || brand.contains("oppo") ||
            brand.contains("realme") -> "Forced"
        brand.contains("xiaomi") || brand.contains("redmi") ||
            brand.contains("poco") -> "Xiaomi"
        else -> "AOSP"
    }
    val methodLabel = when (method) {
        "SAMSUNG" -> "Samsung"; "FORCED" -> "Forced"; "AOSP" -> "AOSP"
        "VIVO" -> "Vivo"; "XIAOMI" -> "Xiaomi"
        else -> "Auto ($autoName)"
    }
    val last = entries.lastOrNull()
    val lastError = entries.lastOrNull { it.level == "E" }
    return listOf(
        "Foreground" to fg.ifEmpty { "-" },
        "Requested" to ddHzLabel(SelfCheck.desiredHz(c)) +
            " (engine request " + ddHzLabel(Engine.currentHz) + ")",
        "Actual" to ddHzLabel(SelfCheck.actualHz(c)),
        "Keys" to RateWriter.keysSummary(c),
        "Engine" to "Detection " + ddDetectionLabel(detection) +
            if (ddDetectionReady(c, detection)) " (ready)" else " (not ready)" +
            "\nWriting " + ddWriterLabel(writerChoice) +
            if (writerReady != null) " (ready: $writerReady)" else " (not ready)" +
            "\nService " + if (Prefs.serviceOn(c)) "On" else "Off",
        "Accessibility event" to
            (if (bound) "Bound" else "Not bound") +
            ", last event " + ddClock(DravionAccessibilityService.lastEventMs) +
            (if (DravionAccessibilityService.lastPkg.isNotEmpty())
                " (" + DravionAccessibilityService.lastPkg + ")" else "") +
            "\nLast touch " + ddClock(DravionAccessibilityService.lastTouchMs),
        "Refresh method" to methodLabel,
        "Popup window rate" to run {
            val vote = WindowRate.currentVoteHz(c)
            (if (vote > 0) "MiraHz window voting ${vote}Hz"
             else "MiraHz window on Auto") +
                ". Only MiraHz windows can vote for the held rate;" +
                " another app's popup (WhatsApp, GameSpace) may" +
                " still dip the panel while it is open."
        },
        "Last change" to (Prefs.stringSafe(diag, "time", "") ?: "").ifEmpty { "-" } +
            " · " + (Prefs.stringSafe(diag, "fg", "") ?: "").ifEmpty { "-" } +
            " · " + ddHzLabel(Prefs.intSafe(diag, "req", 0)) +
            (if (last != null) "\nLast log ${last.time} ${last.level} " +
                "${last.tag} ${last.msg}" else ""),
        "Self-check" to SelfCheck.lastResult +
            if (SelfCheck.inUsageFallback) " (Usage Access fallback active)" else "",
        "Last error" to (lastError?.let { "${it.time} ${it.tag} ${it.msg}" }
            ?: "None")
    )
}

private fun ddLoadSnapshot(c: Context, crashExtra: Boolean): DdSnapshot {
    val entries = ddParseLog(EventLog.read(c) ?: "")
    val ui = Prefs.ui(c)
    // Corrupt prefs types must never crash Diagnostics itself.
    fun safeBoolean(k: String) =
        try { ui.getBoolean(k, false) } catch (_: Exception) { false }
    fun safeString(k: String) =
        try { Prefs.stringSafe(ui, k, "") ?: "" } catch (_: Exception) { "" }
    fun safeLong(k: String) =
        try { Prefs.longSafe(ui, k, 0L) } catch (_: Exception) { 0L }
    return DdSnapshot(
        entries = entries,
        info = try { ddInfoRows(c, entries) } catch (_: Exception) { emptyList() },
        crashPending = crashExtra || safeBoolean("crash_pending227"),
        crashInfo = safeString("crash_info227"),
        crashMeta = run {
            val v = safeString("crash_version227")
            val at = safeLong("crash_at227")
            listOf(
                if (v.isNotEmpty()) "MiraHz $v" else "",
                if (at > 0L) ddClock(at) else ""
            ).filter { it.isNotEmpty() }.joinToString(" · ")
        }
    )
}

/** Theme-matched error colours (no hardcoded pale red in Dark/AMOLED). */
private fun ddIsDark(pal: DdPalette): Boolean {
    val bg = pal.p[0]
    val lum = (0.299 * android.graphics.Color.red(bg) +
        0.587 * android.graphics.Color.green(bg) +
        0.114 * android.graphics.Color.blue(bg)) / 255.0
    return lum < 0.5
}

private fun ddErrorFg(pal: DdPalette): Color =
    if (ddIsDark(pal)) Color(0xFFFF8A80) else Color(0xFFB3261E)

private fun ddErrorBg(pal: DdPalette): Color =
    Color(0xFFB3261E).copy(alpha = if (ddIsDark(pal)) 0.28f else 0.12f)

/**
 * Log icon + colour per level/tag. Colours are deliberately NOT the accent:
 * info blue, success green check, warning amber, error red, and a distinct
 * hue per source tag, with Dark/AMOLED variants for contrast.
 */
private fun ddLogIcon(e: DdEntry, dark: Boolean): Pair<Int, Color> {
    fun c(light: Long, darkC: Long) = Color(if (dark) darkC else light)
    if (e.level == "E") return R.drawable.dr_ic_error to c(0xFFB3261E, 0xFFFF8A80)
    if (e.level == "W") return R.drawable.dr_ic_warning to c(0xFF9A6200, 0xFFFFC24D)
    val t = e.tag
    // Only a real error (level E, handled above) gets the red icon.
    // Info lines about a crash report are plain info, never red.
    return when {
        t.contains("Shizuku", true) ->
            R.drawable.dr_ic_terminal to c(0xFF6A3EC9, 0xFFC4A6FF)
        t.contains("Wireless", true) ->
            R.drawable.dr_ic_wifi to c(0xFF00708C, 0xFF4DD8F0)
        t.contains("Accessibility", true) ->
            R.drawable.dr_ic_accessibility to c(0xFF3949C6, 0xFF9AA8FF)
        t.contains("Usage", true) ->
            R.drawable.dr_ic_usage to c(0xFFB85C00, 0xFFFFB066)
        t.contains("Engine", true) || t.contains("Monitor", true) ->
            R.drawable.dr_ic_bolt to c(0xFFB26A00, 0xFFFFD24D)
        t.contains("Writer", true) || t.contains("Rate", true) ->
            R.drawable.dr_ic_tune to c(0xFFC2187A, 0xFFFF8AC2)
        t.contains("Overlay", true) ->
            R.drawable.dr_ic_leaf to c(0xFF2E7D32, 0xFF8FE388)
        t.contains("Appearance", true) || t.contains("Theme", true) ->
            R.drawable.dr_ic_palette to c(0xFF7B1FA2, 0xFFD69BFF)
        t.contains("Battery", true) || t.contains("Power", true) ->
            R.drawable.dr_ic_battery_charging to c(0xFF00806B, 0xFF4DE3C2)
        t.contains("Backup", true) ->
            R.drawable.dr_ic_export to c(0xFF5D4037, 0xFFD7A98C)
        t.contains("Boot", true) ->
            R.drawable.dr_ic_refresh to c(0xFF00695C, 0xFF4DD8C8)
        t.contains("Anim", true) ->
            R.drawable.dr_ic_play to c(0xFFC62855, 0xFFFF8FA8)
        t.contains("App", true) ->
            R.drawable.dr_ic_apps to c(0xFF455A9E, 0xFFA3B8F5)
        t.contains("Tab", true) || t.contains("Settings", true) ->
            R.drawable.dr_ic_settings to c(0xFF546E7A, 0xFFB0C4DE)
        t.contains("Smart", true) || t.contains("SelfCheck", true) ->
            R.drawable.dr_ic_success to c(0xFF1E7A34, 0xFF7EE08A)
        t.contains("Diagnostics", true) ->
            R.drawable.dr_ic_info to c(0xFF1565C0, 0xFF7FB8FF)
        e.msg.contains("applied", true) || e.msg.contains("granted", true) ||
            e.msg.contains("connected", true) || e.msg.contains("working", true) ->
            R.drawable.dr_ic_success to c(0xFF1E7A34, 0xFF7EE08A)
        else -> R.drawable.dr_ic_info to c(0xFF1565C0, 0xFF7FB8FF)
    }
}

/**
 * Diagnostics: pill header (back + M/Hz logo + title, info minimized to one
 * line, chevron expands the full info card), circle toolbar Refresh / Copy /
 * Export / Delete, Event log title with Showing X of Y, search (spaces kept),
 * manual multi-select level filter sheet, pause/play, grouped repeats xN,
 * newest first, backup card, dock bottom padding. Log read/parse and copy
 * run off the main thread; auto-refresh pauses with the lifecycle.
 * Copy/Export are always chronological, all entries.
 */
@Composable
fun DiagnosticsScreen(onBack: (() -> Unit)? = null) {
    val c = LocalContext.current
    val activity = c.ddActivity()
    val pal = ddRememberPalette()
    val scope = rememberCoroutineScope()
    var tick by remember { mutableIntStateOf(0) }
    // 0.11.7: query/filter/paused drafts survive rotation/process death.
    var paused by rememberSaveable { mutableStateOf(false) }
    // Initial state from the lifecycle itself, not assumed true:
    // a composition created while paused must not tick.
    var resumed by remember {
        mutableStateOf((activity as? androidx.lifecycle.LifecycleOwner)
            ?.lifecycle?.currentState
            ?.isAtLeast(Lifecycle.State.RESUMED) ?: true)
    }
    var levelsText by rememberSaveable { mutableStateOf("IWE") }
    val levels: Set<String> = levelsText.map { it.toString() }.toSet()
    fun setLevels(v: Set<String>) { levelsText = v.joinToString("") }
    var query by rememberSaveable { mutableStateOf("") }
    var effectiveQuery by remember { mutableStateOf("") }
    var expanded by remember { mutableStateOf<Set<Int>>(emptySet()) }
    var sheet by remember { mutableStateOf<String?>(null) }
    var infoOpen by remember { mutableStateOf(false) }
    var snapshot by remember { mutableStateOf(DdSnapshot()) }
    // 0.12.12 minimizable Logs section, same pattern as the
    // Settings sections: collapsed state in ui prefs (safe-read,
    // default expanded so old behaviour is unchanged), survives
    // rotation/process death, and round-trips in backup.
    var logsExpanded by remember {
        mutableStateOf(!Prefs.sectionCollapsed(c, Prefs.SECTION_DIAG_LOGS))
    }
    val keyboard = LocalSoftwareKeyboardController.current
    // Lifecycle pause: no 2s reloads while the screen is not resumed.
    DisposableEffect(activity) {
        val act = activity
        if (act == null) {
            onDispose { }
        } else {
            val observer = LifecycleEventObserver { _, event ->
                when (event) {
                    Lifecycle.Event.ON_RESUME -> resumed = true
                    Lifecycle.Event.ON_PAUSE -> resumed = false
                    else -> { }
                }
            }
            val owner = act as? androidx.lifecycle.LifecycleOwner
            owner?.lifecycle?.addObserver(observer)
            onDispose { owner?.lifecycle?.removeObserver(observer) }
        }
    }

    // Battery switch "Diagnostics live refresh" OFF: load once on
    // open, no 2s re-read/re-parse while this screen stays open.
    val diagLiveRefresh = Prefs.battOn(c, Prefs.BATT_DIAG_REFRESH)
    LaunchedEffect(paused, resumed, diagLiveRefresh) {
        while (diagLiveRefresh && !paused && resumed) { delay(2000); tick++ }
    }

    // Background read + parse; only the finished snapshot reaches the UI,
    // so the list never scroll-jumps from a main-thread re-read.
    LaunchedEffect(tick) {
        val crashExtra = activity?.intent
            ?.getBooleanExtra("dr_crash", false) == true
        val loaded = withContext(Dispatchers.IO) { ddLoadSnapshot(c, crashExtra) }
        snapshot = loaded
    }

    // Debounce search; the field itself keeps spaces (no per-keystroke trim).
    LaunchedEffect(query) {
        delay(150)
        effectiveQuery = query.trim()
    }

    val all = snapshot.entries
    val filtered = remember(all, levels, effectiveQuery) {
        all.filter { e ->
            e.level in levels &&
                (effectiveQuery.isEmpty() ||
                    e.raw.contains(effectiveQuery, ignoreCase = true))
        }
    }
    val shown = remember(filtered) {
        val groups = mutableListOf<Pair<DdEntry, MutableList<String>>>()
        for (e in filtered) {
            val last = groups.lastOrNull()
            if (last != null && last.first.level == e.level &&
                last.first.tag == e.tag && last.first.msg == e.msg) {
                last.second.add(e.time)
            } else groups.add(e to mutableListOf(e.time))
        }
        groups.map { DdGroup(it.first, it.second) }.asReversed()
    }
    val dark = ddIsDark(pal)
    val accentReadable = Color(UiKit.accentReadable(c))

    // Fix round: the page itself scrolls and the log list has
    // a bounded height, so info/crash card + toolbar + Logs +
    // backup can never clip each other off-screen on short
    // heights or with the keyboard up. List height follows the
    // window (tall phone = tall list), clamped so the backup
    // card stays one short scroll away.
    BoxWithConstraints(Modifier.fillMaxSize().background(pal.bg)) {
    val logsListHeight = (maxHeight - 360.dp).coerceIn(300.dp, 640.dp)
    Column(Modifier.fillMaxSize().statusBarsPadding()
        .navigationBarsPadding().imePadding()
        .verticalScroll(rememberScrollState())
        .padding(horizontal = 16.dp)) {
        Spacer(Modifier.height(14.dp))
        // Pill header: back + M/Hz logo + title. Info minimized by default
        // (one line); chevron expands the full info card below.
        Row(Modifier.fillMaxWidth().heightIn(min = 56.dp)
            .shadow(pal.glowDp.dp, RoundedCornerShape(28.dp),
                ambientColor = pal.accentC, spotColor = pal.accentC)
            .clip(RoundedCornerShape(28.dp)).background(pal.card)
            .padding(start = 8.dp, end = 8.dp, top = 4.dp, bottom = 4.dp),
            verticalAlignment = Alignment.CenterVertically) {
            Box(Modifier.size(48.dp).clip(CircleShape)
                .miraClickable {
                    if (onBack != null) onBack() else activity?.finish()
                }
                .semantics { contentDescription = "Back" },
                contentAlignment = Alignment.Center) {
                Icon(painterResource(R.drawable.dr_ic_back),
                    contentDescription = null, tint = pal.text,
                    modifier = Modifier.size(24.dp))
            }
            Box(Modifier.size(38.dp).clip(CircleShape).background(pal.sage)
                .border(1.dp, pal.outline, CircleShape),
                contentAlignment = Alignment.Center) {
                Image(painterResource(R.drawable.dr_launcher_foreground),
                    contentDescription = "MiraHz",
                    colorFilter = ColorFilter.tint(accentReadable, BlendMode.SrcAtop),
                    modifier = Modifier.size(36.dp))
            }
            Column(Modifier.weight(1f).padding(start = 12.dp)) {
                Text("Diagnostics", color = pal.text, fontSize = 18.sp,
                    fontWeight = FontWeight.Bold, maxLines = 1)
                val hz = if (Engine.currentHz > 0) "${Engine.currentHz}Hz" else "Auto"
                Text("$hz · ${all.size} entries" +
                    if (paused) " · Paused" else "",
                    color = pal.muted, fontSize = 12.sp, maxLines = 1)
            }
            Box(Modifier.size(48.dp).clip(CircleShape)
                .miraClickable {
                    infoOpen = !infoOpen
                    UiKit.pill(c, if (infoOpen) "Diagnostics info expanded"
                        else "Diagnostics info minimized")
                }
                .semantics {
                    contentDescription =
                        if (infoOpen) "Minimize info" else "Expand info"
                }, contentAlignment = Alignment.Center) {
                Icon(painterResource(R.drawable.dr_ic_chevron),
                    contentDescription = null,
                    tint = pal.muted,
                    modifier = Modifier.size(22.dp)
                        .rotate(if (infoOpen) -90f else 90f))
            }
        }

        if (infoOpen) {
            Column(Modifier.fillMaxWidth().padding(top = 10.dp)
                .heightIn(max = 240.dp)
                .clip(RoundedCornerShape(22.dp)).background(pal.card)
                .verticalScroll(rememberScrollState())
                .padding(horizontal = 16.dp, vertical = 12.dp)) {
                if (snapshot.info.isEmpty()) {
                    Text("Loading info...", color = pal.muted, fontSize = 13.sp)
                }
                snapshot.info.forEachIndexed { i, (label, value) ->
                    if (i > 0) Spacer(Modifier.height(8.dp))
                    Text(label, color = pal.muted, fontSize = 12.sp,
                        fontWeight = FontWeight.Bold)
                    Text(value, color = pal.text, fontSize = 14.sp)
                }
            }
        }

        if (snapshot.crashPending) {
            Column(Modifier.fillMaxWidth().padding(top = 10.dp)
                .clip(RoundedCornerShape(22.dp)).background(ddErrorBg(pal))
                .padding(horizontal = 16.dp, vertical = 14.dp)) {
                Text("App crashed", color = ddErrorFg(pal), fontSize = 16.sp,
                    fontWeight = FontWeight.Bold)
                Text("Save or restore your settings before anything else.",
                    color = pal.text, fontSize = 13.sp,
                    modifier = Modifier.padding(top = 2.dp))
                if (snapshot.crashMeta.isNotBlank()) {
                    Text(snapshot.crashMeta, color = pal.muted,
                        fontSize = 12.sp,
                        modifier = Modifier.padding(top = 4.dp))
                }
                if (snapshot.crashInfo.isNotBlank()) {
                    Text(snapshot.crashInfo.lineSequence().take(3)
                        .joinToString("\n"),
                        color = pal.muted, fontSize = 12.sp,
                        fontFamily = MiraFont,
                        modifier = Modifier.padding(top = 8.dp))
                }
                Row(Modifier.fillMaxWidth().padding(top = 12.dp)) {
                    Box(Modifier.weight(1f).heightIn(min = 48.dp)
                        .clip(RoundedCornerShape(999.dp)).background(pal.accentC)
                        .miraClickable { sheet = "backup" }
                        .padding(horizontal = 12.dp, vertical = 13.dp),
                        contentAlignment = Alignment.Center) {
                        Text("Backup and restore", color = pal.onAccent,
                            fontSize = 14.sp, fontWeight = FontWeight.Bold,
                            maxLines = 1)
                    }
                    Spacer(Modifier.width(10.dp))
                    Box(Modifier.heightIn(min = 48.dp)
                        .clip(RoundedCornerShape(999.dp)).background(pal.card)
                        .miraClickable {
                            com.rrs.dravion.MainApplication.dismissCrash(c)
                            ComposeHost.crashHandoff.value = null
                            activity?.intent?.removeExtra("dr_crash")
                            activity?.intent?.removeExtra("dr_show_backup")
                            activity?.intent?.removeExtra("dr_crash_info")
                            activity?.intent?.removeExtra("dr_crash_loop")
                            tick++
                            UiKit.pill(c, "Crash notice dismissed")
                        }
                        .padding(horizontal = 18.dp, vertical = 13.dp),
                        contentAlignment = Alignment.Center) {
                        Text("Dismiss", color = pal.text, fontSize = 14.sp,
                            fontWeight = FontWeight.Bold)
                    }
                }
            }
        }

        // Toolbar: circle icon buttons with labels, 48dp targets.
        Row(Modifier.fillMaxWidth().padding(top = 12.dp, bottom = 4.dp)) {
            @Composable
            fun toolBtn(iconRes: Int, label: String, red: Boolean = false,
                        action: () -> Unit) {
                Column(Modifier.weight(1f)
                    .clip(RoundedCornerShape(24.dp))
                    .miraClickable { action() }
                    .semantics { contentDescription = label }
                    .padding(vertical = 2.dp),
                    horizontalAlignment = Alignment.CenterHorizontally) {
                    Box(Modifier.size(48.dp).clip(CircleShape)
                        .background(if (red) ddErrorBg(pal) else pal.card),
                        contentAlignment = Alignment.Center) {
                        Icon(painterResource(iconRes), contentDescription = null,
                            tint = if (red) ddErrorFg(pal) else pal.text,
                            modifier = Modifier.size(22.dp))
                    }
                    Text(label, fontSize = 12.sp, fontWeight = FontWeight.Bold,
                        maxLines = 1,
                        color = if (red) ddErrorFg(pal) else pal.text,
                        modifier = Modifier.padding(top = 4.dp))
                }
            }
            toolBtn(R.drawable.dr_ic_refresh, "Refresh") {
                tick++; UiKit.pill(c, "Log refreshed")
            }
            toolBtn(R.drawable.dr_ic_copy, "Copy") {
                // Read + log off the main thread; clipboard set on main.
                scope.launch {
                    val text = withContext(Dispatchers.IO) {
                        (EventLog.read(c) ?: "").trimEnd('\n')
                    }
                    val cm = c.getSystemService(Context.CLIPBOARD_SERVICE)
                        as ClipboardManager
                    cm.setPrimaryClip(ClipData.newPlainText("MiraHz log", text))
                    withContext(Dispatchers.IO) {
                        EventLog.log(c, "I", "Diagnostics",
                            "Log copied (${text.length} chars)")
                    }
                    tick++; UiKit.pill(c, "Log copied")
                }
            }
            toolBtn(R.drawable.dr_ic_export, "Export") {
                val name = "MiraHz-log-" +
                    SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(Date()) + ".txt"
                val i = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                    addCategory(Intent.CATEGORY_OPENABLE); type = "text/plain"
                    putExtra(Intent.EXTRA_TITLE, name)
                }
                try {
                    if (activity != null) {
                        activity.startActivityForResult(i, DIAG_REQ_EXPORT)
                    } else UiKit.pill(c, "Export failed: no file picker")
                } catch (e: Exception) {
                    scope.launch(Dispatchers.IO) {
                        EventLog.log(c, "E", "Diagnostics",
                            "export picker failed ${e.message}")
                    }
                    UiKit.pill(c, "Export failed: no file picker")
                }
            }
            toolBtn(R.drawable.dr_ic_delete, "Delete", red = true) {
                sheet = "delete"
            }
        }

        // Minimizable Logs section (0.12.12): same rounded card
        // header as the Settings sections (sage icon circle,
        // bold title, grey entries summary, rotating chevron,
        // 68dp tap target, TalkBack Expanded/Collapsed). Default
        // expanded; the choice is remembered in prefs + backup.
        // Toolbar above stays visible either way, and Copy/Export
        // always read the full log file, collapsed or not.
        Column(Modifier.fillMaxWidth().padding(top = 10.dp)
            .shadow(pal.glowDp.dp, RoundedCornerShape(26.dp),
                ambientColor = pal.accentReadable,
                spotColor = pal.accentReadable)
            .clip(RoundedCornerShape(26.dp)).background(pal.card)) {
            DdSectionHeader(R.drawable.dr_ic_terminal, "Logs",
                (if (filtered.size == all.size) "${all.size} entries"
                 else "Showing ${filtered.size} of ${all.size} entries") +
                    if (paused) " \u00b7 Paused" else "",
                logsExpanded, false, pal) {
                logsExpanded = !logsExpanded
                Prefs.ui(c).edit()
                    .putBoolean(Prefs.SECTION_DIAG_LOGS, !logsExpanded)
                    .apply()
                if (!logsExpanded) {
                    // Collapsing must not leave the keyboard
                    // behind. Hide only, never clearFocus (the
                    // 0.12.12 crash loop: Android re-focuses the
                    // only focusable field at once). The search
                    // field leaves composition when collapsed,
                    // and re-expanding starts it locked again.
                    try { keyboard?.hide() } catch (_: Exception) {}
                }
                UiKit.pill(c, if (logsExpanded) "Logs expanded"
                    else "Logs minimized")
            }
            if (logsExpanded) {
        Row(Modifier.fillMaxWidth()
            .padding(start = 12.dp, end = 12.dp, top = 2.dp, bottom = 6.dp),
            verticalAlignment = Alignment.CenterVertically) {
            Text("Showing ${filtered.size} of ${all.size}",
                color = pal.muted, fontSize = 13.sp,
                fontWeight = FontWeight.Bold,
                modifier = Modifier.weight(1f))
            Box(Modifier.size(48.dp).clip(CircleShape).background(pal.cardInner)
                .miraClickable {
                    paused = !paused
                    UiKit.pill(c, if (paused) "Log paused" else "Log resumed")
                }
                .semantics {
                    contentDescription =
                        if (paused) "Resume live log" else "Pause live log"
                }, contentAlignment = Alignment.Center) {
                Icon(painterResource(
                    if (paused) R.drawable.dr_ic_play else R.drawable.dr_ic_pause),
                    contentDescription = null,
                    tint = pal.text, modifier = Modifier.size(24.dp))
            }
        }

        // Search + manual multi-select filter
        Row(Modifier.fillMaxWidth()
            .padding(start = 12.dp, end = 12.dp, bottom = 10.dp),
            verticalAlignment = Alignment.CenterVertically) {
            DdSearchField(query, "Search log...", pal, Modifier.weight(1f)) {
                query = it
            }
            Spacer(Modifier.width(10.dp))
            val filterLabel = when {
                levels.size == 3 -> "All"
                levels.size == 1 -> when (levels.first()) {
                    "I" -> "Info"; "W" -> "Warning"; else -> "Error"
                }
                else -> "${levels.size} levels"
            }
            Row(Modifier.heightIn(min = 52.dp)
                .clip(RoundedCornerShape(999.dp)).background(pal.cardInner)
                .border(1.dp, pal.outline.copy(alpha = 0.55f),
                    RoundedCornerShape(999.dp))
                .miraClickable { sheet = "filter" }
                .semantics { contentDescription = "Filter log: $filterLabel" }
                .padding(horizontal = 16.dp, vertical = 14.dp),
                verticalAlignment = Alignment.CenterVertically) {
                Icon(painterResource(R.drawable.dr_ic_filter),
                    contentDescription = null, tint = pal.text,
                    modifier = Modifier.size(20.dp))
                Spacer(Modifier.width(6.dp))
                Text(filterLabel, color = pal.text, fontSize = 14.sp,
                    fontWeight = FontWeight.Bold, maxLines = 1)
            }
        }

        LazyColumn(Modifier.height(logsListHeight),
            contentPadding = PaddingValues(
                start = 12.dp, end = 12.dp, bottom = 14.dp)) {
            if (shown.isEmpty()) {
                item(key = "empty") {
                    Text(if (all.isEmpty()) "No log entries yet" else "No results",
                        color = pal.muted, fontSize = 15.sp,
                        textAlign = TextAlign.Center,
                        modifier = Modifier.fillMaxWidth().padding(vertical = 40.dp))
                }
            }
            items(shown, key = { g -> g.first.idx }) { g ->
                val e = g.first
                val open = e.idx in expanded
                Row(Modifier.fillMaxWidth().padding(bottom = 8.dp)
                    .clip(RoundedCornerShape(20.dp)).background(pal.cardInner)
                    .then(if (g.times.size > 1) Modifier.miraClickable {
                        expanded = if (open) expanded - e.idx else expanded + e.idx
                        UiKit.pill(c, if (open) "Collapse repeated log entries"
                            else "Expand repeated log entries")
                    } else Modifier)
                    .padding(horizontal = 14.dp, vertical = 12.dp)) {
                    val (iconRes, iconColor) = ddLogIcon(e, dark)
                    Box(Modifier.size(36.dp).clip(CircleShape)
                        .background(iconColor.copy(alpha = 0.14f)),
                        contentAlignment = Alignment.Center) {
                        Icon(painterResource(iconRes),
                            contentDescription = "${e.tag} ${e.level}",
                            tint = iconColor,
                            modifier = Modifier.size(20.dp))
                    }
                    Column(Modifier.weight(1f).padding(start = 12.dp)) {
                        Text(e.msg, color = pal.text, fontSize = 14.sp,
                            fontWeight = FontWeight.Bold)
                        Text("${e.tag} · ${g.times.lastOrNull() ?: e.time}" +
                            if (g.times.size > 1) " · x${g.times.size}" else "",
                            color = pal.muted, fontSize = 12.sp,
                            modifier = Modifier.padding(top = 3.dp))
                        if (open && g.times.size > 1) {
                            val lines = g.times.asReversed().take(100)
                            Text(lines.joinToString("\n") {
                                "$it  ${e.level} ${e.tag} ${e.msg}"
                            } + if (g.times.size > 100)
                                "\n+${g.times.size - 100} more (Copy or Export " +
                                    "has the full log)" else "",
                                color = pal.muted, fontSize = 12.sp,
                                fontFamily = MiraFont,
                                modifier = Modifier.padding(top = 8.dp))
                        }
                    }
                    if (g.times.size > 1) {
                        Box(Modifier.clip(RoundedCornerShape(999.dp))
                            .background(pal.card)
                            .padding(horizontal = 12.dp, vertical = 6.dp)) {
                            Text("x${g.times.size}", color = pal.text,
                                fontSize = 13.sp, fontWeight = FontWeight.Bold)
                        }
                    }
                }
            }
        }
            }
        }
        // Backup card, always available (also on the crash card
        // above), even while Logs is minimized.
        Column(Modifier.fillMaxWidth().padding(top = 10.dp)
            .heightIn(min = 48.dp)
            .clip(RoundedCornerShape(22.dp)).background(pal.card)
            .miraClickable { sheet = "backup" }
            .semantics { contentDescription = "Backup and restore" }
            .padding(horizontal = 18.dp, vertical = 16.dp)) {
            Text("Backup and restore", color = pal.text, fontSize = 16.sp,
                fontWeight = FontWeight.Bold)
            Text("Save or load settings file", color = pal.muted,
                fontSize = 13.sp)
        }
        Spacer(Modifier.height(16.dp))
    }
    }

    when (sheet) {
        "filter" -> {
            var draft by remember(levels) { mutableStateOf(levels) }
            MiraBottomSheet("Filter log", "Tick the levels to show, then Apply",
                onDismiss = { sheet = null }) {
                @Composable
                fun checkRow(label: String, checked: Boolean, onTap: () -> Unit) {
                    Row(Modifier.fillMaxWidth().padding(top = 8.dp)
                        .heightIn(min = 52.dp)
                        .clip(RoundedCornerShape(18.dp))
                        .background(if (checked) pal.sage else pal.cardInner)
                        .miraClickable { onTap() }
                        .semantics {
                            contentDescription =
                                "$label, ${if (checked) "shown" else "hidden"}"
                        }
                        .padding(horizontal = 16.dp, vertical = 12.dp),
                        verticalAlignment = Alignment.CenterVertically) {
                        Box(Modifier.size(24.dp)
                            .clip(RoundedCornerShape(7.dp))
                            .background(if (checked) pal.accentC else Color.Transparent)
                            .border(2.dp,
                                if (checked) pal.accentC else pal.outline,
                                RoundedCornerShape(7.dp)),
                            contentAlignment = Alignment.Center) {
                            if (checked) Text("✓", color = pal.onAccent,
                                fontSize = 15.sp, fontWeight = FontWeight.Bold)
                        }
                        Spacer(Modifier.width(12.dp))
                        Text(label, color = pal.text, fontSize = 15.sp,
                            fontWeight = FontWeight.Bold,
                            modifier = Modifier.weight(1f))
                    }
                }
                checkRow("All", draft.size == 3) {
                    draft = if (draft.size == 3) emptySet()
                        else setOf("I", "W", "E")
                }
                checkRow("Info", "I" in draft) {
                    draft = if ("I" in draft) draft - "I" else draft + "I"
                }
                checkRow("Warning", "W" in draft) {
                    draft = if ("W" in draft) draft - "W" else draft + "W"
                }
                checkRow("Error", "E" in draft) {
                    draft = if ("E" in draft) draft - "E" else draft + "E"
                }
                if (draft.isEmpty()) {
                    Text("Tick at least one level, or tap Clear to show all.",
                        color = ddErrorFg(pal), fontSize = 13.sp,
                        modifier = Modifier.padding(top = 10.dp))
                }
                Row(Modifier.fillMaxWidth().padding(top = 14.dp)) {
                    Box(Modifier.weight(1f).heightIn(min = 52.dp)
                        .clip(RoundedCornerShape(999.dp)).background(pal.cardInner)
                        .miraClickable { draft = setOf("I", "W", "E") }
                        .padding(vertical = 15.dp),
                        contentAlignment = Alignment.Center) {
                        Text("Clear", color = pal.text, fontSize = 15.sp,
                            fontWeight = FontWeight.Bold)
                    }
                    Spacer(Modifier.width(10.dp))
                    Box(Modifier.weight(1f).heightIn(min = 52.dp)
                        .clip(RoundedCornerShape(999.dp))
                        .background(if (draft.isEmpty()) pal.outline else pal.accentC)
                        .miraClickable(enabled = draft.isNotEmpty()) {
                            setLevels(draft)
                            sheet = null
                            UiKit.pill(c, "Filter applied: " +
                                if (draft.size == 3) "All levels"
                                else draft.joinToString(", ") {
                                    when (it) {
                                        "I" -> "Info"; "W" -> "Warning"
                                        else -> "Error"
                                    }
                                })
                        }
                        .padding(vertical = 15.dp),
                        contentAlignment = Alignment.Center) {
                        Text("Apply",
                            color = if (draft.isEmpty()) pal.muted else pal.onAccent,
                            fontSize = 15.sp, fontWeight = FontWeight.Bold)
                    }
                }
                Spacer(Modifier.height(8.dp))
            }
        }
        "delete" -> MiraConfirmSheet("Delete event log?",
            "All diagnostic log entries will be deleted. This cannot be undone.",
            "Delete log", onDismiss = { sheet = null }) {
            expanded = emptySet()
            sheet = null
            scope.launch {
                withContext(Dispatchers.IO) { EventLog.clear(c) }
                tick++
                UiKit.pill(c, "Log deleted")
            }
        }
        "backup" -> BackupChoiceSheet { sheet = null }
    }
}
