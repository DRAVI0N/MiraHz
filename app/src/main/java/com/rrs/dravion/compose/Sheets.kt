package com.rrs.dravion.compose

import android.app.Activity
import android.app.AppOpsManager
import android.app.Dialog
import android.content.Context
import android.content.ContextWrapper
import android.content.Intent
import android.graphics.Color as AndroidColor
import android.os.Process
import android.provider.Settings
import android.view.Window
import android.view.WindowManager
import androidx.activity.ComponentActivity
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.gestures.detectDragGestures
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.Text
import androidx.compose.material3.rememberModalBottomSheetState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.ComposeView
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.semantics.ProgressBarRangeInfo
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.semantics.role
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.stateDescription
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.progressBarRangeInfo
import androidx.compose.ui.semantics.setProgress
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.setViewTreeLifecycleOwner
import androidx.savedstate.setViewTreeSavedStateRegistryOwner
import com.rrs.dravion.Engine
import com.rrs.dravion.EventLog
import com.rrs.dravion.Prefs
import com.rrs.dravion.R
import com.rrs.dravion.WindowRate
import com.rrs.dravion.shizuku.ShizukuShell
import com.rrs.dravion.ui.Backup
import com.rrs.dravion.ui.UiKit
import com.rrs.dravion.wireless.DravionWireless
import kotlin.math.atan2
import kotlin.math.cos
import kotlin.math.roundToInt
import kotlin.math.sin
import kotlin.math.sqrt

/** Palette from UiKit.palette: bg, card, cardInner, sage, text, muted,
 *  primary, onPrimary, outline, dock, sheet. Accent stays exact raw. */
internal class DdPalette(val p: IntArray, val accent: Int, val glowDp: Int = 6,
                         val dark: Boolean = false, val rippleEnabled: Boolean = true,
                         val animScale: Float = 1f) {
    val bg get() = Color(p[0]); val card get() = Color(p[1])
    val cardInner get() = Color(p[2]); val sage get() = Color(p[3])
    val text get() = Color(p[4]); val muted get() = Color(p[5])
    val primary get() = Color(p[6]); val onPrimary get() = Color(p[7])
    val outline get() = Color(p[8]); val dock get() = Color(p[9])
    val sheet get() = Color(p[10]); val accentC get() = Color(accent)
    val onAccent get() = Color(ddOnColor(accent))
    /** The one readable accent token (bug 16): all icon/text tints use
     *  this; raw accentC is only for fills with an onAccent glyph. */
    val accentReadable get() = Color(miraAccentReadableInt(accent, dark, p[0]))
}

internal fun ddPalette(c: Context): DdPalette {
    val raw = try { UiKit.palette(c) } catch (_: Exception) { null }
    val fallback = intArrayOf(
        0xFFF3F5EC.toInt(), 0xFFE7EDDB.toInt(), 0xFFEFF3E1.toInt(), 0xFFDDE8CE.toInt(),
        0xFF171C11.toInt(), 0xFF5F6656.toInt(), 0xFF4F6430.toInt(), 0xFFFFFFFF.toInt(),
        0xFFC4CCB6.toInt(), 0xFFE9EBE0.toInt(), 0xFFE7EDDB.toInt()
    )
    val base = if (raw != null && raw.size >= 11) raw else fallback
    val accent = try { UiKit.accent(c) } catch (_: Exception) { 0xFFABFF19.toInt() }
    // Custom/Dynamic tints bg/card/dock/sheet too (bug 46); default glow
    // is clearly visible in Light/Dark/AMOLED (bug 45).
    val p = miraTintPalette(base, accent, UiKit.isDark(c), UiKit.isAmoled(c),
        miraCustomOrDynamic(c))
    return DdPalette(p, accent, miraGlowDp(c), UiKit.isDark(c),
        miraRippleEnabled(c), miraAnimScale(c))
}

/**
 * Live palette: re-reads UiKit.palette() whenever an appearance pref
 * changes, even while a bottom sheet is open. The old remember(tick=0)
 * cache froze the sheet container on the theme it opened with while the
 * sheet content (refreshed by the caller's tick) moved to the new theme
 * — pale sheet, black cards, white-on-light labels.
 */
@Composable internal fun ddRememberPalette(tick: Int = 0): DdPalette {
    val c = LocalContext.current
    var prefTick by remember { androidx.compose.runtime.mutableIntStateOf(0) }
    androidx.compose.runtime.DisposableEffect(c) {
        val prefs = Prefs.ui(c)
        val listener = android.content.SharedPreferences
            .OnSharedPreferenceChangeListener { _, key ->
                if (key == null || key == "dr_theme" || key == "appearance_mode" ||
                    key == "dr_accent" || key == "dr_accent_custom" ||
                    key == "dr_dynamic" || key == "dr_amoled" ||
                    key == "dr_shadow_level" || key == "dr_motion_fx" ||
                    key == "dr_ripple_fx" || key == "dr_animation"
                ) prefTick++
            }
        prefs.registerOnSharedPreferenceChangeListener(listener)
        onDispose { prefs.unregisterOnSharedPreferenceChangeListener(listener) }
    }
    return remember(tick, prefTick, c) { ddPalette(c) }
}

/** Glyph on a raw accent fill: best-contrast black/white (bugs 16/46). */
internal fun ddOnColor(bg: Int): Int = miraOnColor(bg)

/** 0.11.7 contrast tokens: >=4.5:1 in Light and Dark/AMOLED.
 *  Light red #B3261E on white 6.5:1, dark #FF8A80 on black 9.2:1;
 *  light amber #9A6200, dark amber #FFC24D. */
internal fun ddErrorColor(pal: DdPalette): Color =
    if (pal.dark) Color(0xFFFF8A80) else Color(0xFFB3261E)
internal fun ddAmberColor(pal: DdPalette): Color =
    if (pal.dark) Color(0xFFFFC24D) else Color(0xFF9A6200)

/** Robust hex parse (bug 41): #RGB, RRGGBB, #RRGGBB, AARRGGBB. */
internal fun ddParseHex(raw: String): Int? {
    val t = raw.trim().removePrefix("#").uppercase()
    if (t.isEmpty() || t.any { it !in "0123456789ABCDEF" }) return null
    val full = when (t.length) {
        3 -> t.map { "$it$it" }.joinToString("")
        6 -> t
        8 -> t.substring(2)
        else -> return null
    }
    return try { AndroidColor.parseColor("#$full") } catch (_: Exception) { null }
}

internal fun ddHex(color: Int): String = String.format("#%06X", color and 0xFFFFFF)

internal fun Context.ddActivity(): Activity? {
    var ctx: Context? = this
    while (ctx is ContextWrapper) {
        if (ctx is Activity) return ctx
        ctx = ctx.baseContext
    }
    return ctx as? Activity
}

// ---------- engine readiness (exact Kotlin checks) ----------

internal fun ddAccessibilityOn(c: Context): Boolean = try {
    val enabled = Settings.Secure.getString(
        c.contentResolver, Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES) ?: ""
    enabled.split(':').any {
        it.equals("${c.packageName}/com.rrs.dravion.services.DravionAccessibilityService", true) ||
            it.equals("${c.packageName}/.services.DravionAccessibilityService", true)
    } && Settings.Secure.getInt(c.contentResolver, Settings.Secure.ACCESSIBILITY_ENABLED, 0) == 1
} catch (_: Exception) { false }

internal fun ddUsageGranted(c: Context): Boolean {
    try {
        val ops = c.getSystemService(Context.APP_OPS_SERVICE) as AppOpsManager
        @Suppress("DEPRECATION")
        if (ops.checkOpNoThrow(AppOpsManager.OPSTR_GET_USAGE_STATS,
                Process.myUid(), c.packageName) == AppOpsManager.MODE_ALLOWED) return true
    } catch (_: Exception) {}
    return try {
        val usm = c.getSystemService(Context.USAGE_STATS_SERVICE)
            as android.app.usage.UsageStatsManager
        val now = System.currentTimeMillis()
        !usm.queryUsageStats(android.app.usage.UsageStatsManager.INTERVAL_DAILY,
            now - 86_400_000, now).isNullOrEmpty()
    } catch (_: Exception) { false }
}

internal fun ddDetectionReady(c: Context, which: String): Boolean =
    if (which == "accessibility") ddAccessibilityOn(c) else ddUsageGranted(c)

internal fun ddWriterReadyWhich(c: Context, which: String): Boolean = try {
    when (which) {
        "wireless" -> DravionWireless.isConnected() || DravionWireless.isPaired(c)
        "shizuku" -> ShizukuShell.ready(c)
        else -> Settings.System.canWrite(c)
    }
} catch (_: Exception) { false }

internal fun ddDetectionChoice(c: Context): String =
    Prefs.stringSafe(Prefs.ui(c), "dr_active_engine", "accessibility") ?: "accessibility"

internal fun ddWriterChoice(c: Context): String {
    val v = Prefs.stringSafe(Prefs.ui(c), "dr_writer_engine", "modify") ?: "modify"
    return if (v == "wireless" || v == "shizuku") v else "modify"
}

internal fun ddDetectionLabel(which: String) =
    if (which == "accessibility") "Accessibility" else "Usage Access"

internal fun ddWriterLabel(which: String) = when (which) {
    "wireless" -> "Wireless debugging"; "shizuku" -> "Shizuku"
    else -> "Modify system settings"
}

// ---------- shared widgets ----------

/**
 * The one jelly/metaball switch (bug 48): DdSwitch is only a palette-shaped
 * wrapper over MiraJellySwitch, so Settings/Permissions/Service all share
 * the exact same switch, Role.Switch semantics and animation-intensity
 * behaviour (bug 38). 48dp touch target.
 */
@Composable
internal fun DdSwitch(checked: Boolean, enabled: Boolean = true,
                      pal: DdPalette, contentDescription: String? = null,
                      onChange: (Boolean) -> Unit) {
    MiraJellySwitch(
        checked = checked,
        onCheckedChange = { onChange(it) },
        enabled = enabled,
        contentDescription = contentDescription
    )
}

/**
 * Slider style 5 "Value Bubble" (user-picked from the options photo,
 * supersedes Option-4): thinner pill track, white thumb with an accent
 * dot, and a dark value bubble with a tail floating above the thumb,
 * always visible. DdSlider is the one shared slider, so every slider in
 * the app gets it. Bubble space is reserved (98dp total) so it never
 * clips or covers the label above; touch height stays 48dp at the track.
 */
@Composable
internal fun DdSlider(value: Float, valueRange: ClosedFloatingPointRange<Float>,
                      pal: DdPalette, modifier: Modifier = Modifier,
                      label: String = "Slider",
                      fillColor: Color = pal.accentC,
                      // Visible inactive track in Light/Dark/AMOLED alike
                      // (sage was near-black on an AMOLED sheet).
                      trackColor: Color = pal.outline.copy(alpha = 0.5f),
                      thumbColor: Color = Color.White,
                      valueLabel: (Float) -> String = { "${it.roundToInt()}" },
                      onValueChange: (Float) -> Unit,
                      onFinished: () -> Unit = {}) {
    val density = LocalDensity.current.density
    val fontScale = LocalDensity.current.fontScale
    val context = LocalContext.current
    val span = (valueRange.endInclusive - valueRange.start).coerceAtLeast(0.0001f)
    val frac = ((value - valueRange.start) / span).coerceIn(0f, 1f)
    // 0.12.6: live callbacks (no stale capture in pointerInput), a light
    // tick only when the displayed value step changes, direction arrow
    // and a bigger bubble while dragging so kam/badhna saaf dikhe.
    val curValue by rememberUpdatedState(value)
    val curLabel by rememberUpdatedState(valueLabel)
    val curChange by rememberUpdatedState(onValueChange)
    val curFinished by rememberUpdatedState(onFinished)
    var dragging by remember { mutableStateOf(false) }
    var direction by remember { mutableStateOf(0) } // -1 down, +1 up
    var lastEmitted by remember { mutableStateOf(value) }
    // External changes (preset, +/-, text field, hex/swatch) resync the
    // step/direction baseline so the next drag compares correctly.
    androidx.compose.runtime.LaunchedEffect(value) {
        if (!dragging) lastEmitted = value
    }
    fun emit(newValue: Float) {
        val v = newValue.coerceIn(valueRange.start, valueRange.endInclusive)
        if (v > lastEmitted) direction = 1 else if (v < lastEmitted) direction = -1
        val stepChanged = curLabel(v) != curLabel(lastEmitted)
        lastEmitted = v
        // Value first, tick after: the strength slider live-saves in
        // onValueChange, so its tick uses the new strength (0.12.6).
        curChange(v)
        if (stepChanged) {
            try { UiKit.vibrateTick(context) } catch (_: Exception) {}
        }
    }
    BoxWithConstraints(modifier.fillMaxWidth().height(98.dp)
        .semantics {
            contentDescription = label
            stateDescription = valueLabel(value)
            progressBarRangeInfo = ProgressBarRangeInfo(value, valueRange)
            setProgress { target ->
                emit(target)
                curFinished()
                true
            }
        }
        .pointerInput(valueRange) {
            detectTapGestures { off ->
                val usable = (size.width - 34f * density).coerceAtLeast(1f)
                val f = ((off.x - 17f * density) / usable).coerceIn(0f, 1f)
                emit(valueRange.start + f * span); curFinished()
            }
        }
        .pointerInput(valueRange) {
            detectDragGestures(
                onDragStart = { dragging = true; direction = 0 },
                onDragEnd = { dragging = false; curFinished() },
                onDragCancel = { dragging = false; curFinished() }
            ) { change, _ ->
                change.consume()
                val usable = (size.width - 34f * density).coerceAtLeast(1f)
                val f = ((change.position.x - 17f * density) / usable).coerceIn(0f, 1f)
                emit(valueRange.start + f * span)
            }
        }
    ) {
        val w = maxWidth
        // Track + fill, centred above the min/max row (48dp touch zone).
        Box(Modifier.align(Alignment.BottomCenter).padding(bottom = 25.dp)
            .fillMaxWidth().height(30.dp)
            .clip(RoundedCornerShape(999.dp)).background(trackColor))
        Box(Modifier.align(Alignment.BottomStart).padding(bottom = 25.dp)
            .width(17.dp + (w - 34.dp) * frac).height(30.dp)
            .clip(RoundedCornerShape(999.dp)).background(fillColor))
        // White thumb with accent dot, centre on the fill end.
        val thumbX = (w - 34.dp) * frac
        Box(Modifier.align(Alignment.BottomStart)
            .offset(x = thumbX, y = (-23).dp)
            .size(34.dp).shadow(4.dp, CircleShape).clip(CircleShape)
            .background(thumbColor)
            .border(1.dp, Color.Black.copy(alpha = 0.12f), CircleShape),
            contentAlignment = Alignment.Center) {
            Box(Modifier.size(11.dp).clip(CircleShape).background(fillColor))
        }
        // Min / max labels under both ends (0.12.6).
        Text(valueLabel(valueRange.start), color = pal.muted,
            fontFamily = MiraFont, fontSize = 11.sp,
            fontWeight = FontWeight.Bold, maxLines = 1,
            modifier = Modifier.align(Alignment.BottomStart))
        Text(valueLabel(valueRange.endInclusive), color = pal.muted,
            fontFamily = MiraFont, fontSize = 11.sp,
            fontWeight = FontWeight.Bold, maxLines = 1,
            modifier = Modifier.align(Alignment.BottomEnd))
        // Dark value bubble + tail above the thumb (photo style 5):
        // dark bubble + white text in EVERY theme, light border so it
        // stays visible on Dark/AMOLED. While dragging the bubble grows
        // and shows the direction arrow; width follows font scale so
        // big system fonts never clip it.
        val bubbleText = when {
            dragging && direction > 0 -> "\u25B2 " + valueLabel(value)
            dragging && direction < 0 -> "\u25BC " + valueLabel(value)
            else -> valueLabel(value)
        }
        val charDp = (if (dragging) 11f else 9f) * fontScale
        val bubbleW = maxOf(if (dragging) 68.dp else 58.dp,
            (bubbleText.length * charDp + 24).dp)
        val bubbleX = (thumbX + 17.dp - bubbleW / 2)
            .coerceIn(0.dp, (w - bubbleW).coerceAtLeast(0.dp))
        val tailX = (thumbX + 17.dp - bubbleX - 4.5.dp)
            .coerceIn(8.dp, (bubbleW - 17.dp).coerceAtLeast(8.dp))
        Box(Modifier.align(Alignment.TopStart)
            .offset(x = bubbleX, y = 4.dp)
            .width(bubbleW)
            .clearAndSetSemantics { },
            contentAlignment = Alignment.TopStart) {
            Column(horizontalAlignment = Alignment.Start) {
                Box(Modifier.width(bubbleW).clip(RoundedCornerShape(999.dp))
                    .background(Color(0xFF1C1E1A))
                    .border(1.dp, Color.White.copy(alpha = 0.35f),
                        RoundedCornerShape(999.dp))
                    .padding(horizontal = 8.dp,
                        vertical = if (dragging) 7.dp else 5.dp),
                    contentAlignment = Alignment.Center) {
                    Text(bubbleText, color = Color.White,
                        fontFamily = MiraFont,
                        fontSize = if (dragging) 16.sp else 13.sp,
                        fontWeight = FontWeight.Bold, maxLines = 1,
                        softWrap = false)
                }
                Box(Modifier.offset(x = tailX, y = (-4).dp).size(9.dp)
                    .rotate(45f).background(Color(0xFF1C1E1A))
                    .border(1.dp, Color.White.copy(alpha = 0.35f),
                        RoundedCornerShape(2.dp)))
            }
        }
    }
}

/** Sage circle tile with a dr_ic_* icon, exact Permissions/Settings style. */
@Composable
internal fun DdIconTile(iconRes: Int, desc: String, pal: DdPalette, size: Int = 52) {
    Box(Modifier.size(size.dp).clip(CircleShape).background(pal.sage),
        contentAlignment = Alignment.Center) {
        Icon(painterResource(iconRes), contentDescription = desc,
            tint = pal.accentReadable, modifier = Modifier.size(24.dp))
    }
}

@Composable
internal fun DdChevron(pal: DdPalette) {
    Icon(painterResource(R.drawable.dr_ic_chevron), contentDescription = null,
        tint = pal.muted, modifier = Modifier.size(22.dp))
}

/**
 * The one search field (App List / Settings / Diagnostics), styled like
 * the app's cards (0.12.2): card surface (not white cardInner), accent
 * glow shadow, outline ring that turns accent on focus, search glyph in
 * the pale sage icon circle used by Settings tiles. Theme/accent/AMOLED
 * all follow the palette.
 */
@Composable
internal fun DdSearchField(value: String, hint: String, pal: DdPalette,
                           modifier: Modifier = Modifier,
                           onChange: (String) -> Unit) {
    var focused by remember { mutableStateOf(false) }
    Row(modifier.heightIn(min = 56.dp)
        .shadow(pal.glowDp.dp, RoundedCornerShape(999.dp),
            ambientColor = pal.accentReadable, spotColor = pal.accentReadable)
        .clip(RoundedCornerShape(999.dp))
        .background(pal.card)
        .border(1.dp,
            if (focused) pal.accentReadable else pal.outline.copy(alpha = 0.55f),
            RoundedCornerShape(999.dp))
        .padding(start = 8.dp, end = 10.dp),
        verticalAlignment = Alignment.CenterVertically) {
        // Icon + hint live in the field's decorationBox and the
        // field is full-height (0.12.12 fix round): tapping
        // anywhere on the pill except Clear - icon, padding,
        // above/below the text line - focuses the search, a
        // real 56dp target, not just the ~20dp text line.
        BasicTextField(value, onChange, singleLine = true,
            textStyle = TextStyle(color = pal.text, fontSize = 15.sp, fontFamily = MiraFont),
            cursorBrush = SolidColor(pal.accentReadable),
            keyboardOptions = KeyboardOptions(imeAction = ImeAction.Search),
            modifier = Modifier.weight(1f).heightIn(min = 56.dp)
                .miraTapHapticObserve()
                .miraNoAutofocus { focused = it }
                .semantics { contentDescription = hint },
            decorationBox = { inner ->
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Box(Modifier.size(40.dp).clip(CircleShape)
                        .background(pal.sage),
                        contentAlignment = Alignment.Center) {
                        Icon(painterResource(R.drawable.dr_ic_search),
                            contentDescription = null,
                            tint = pal.accentReadable,
                            modifier = Modifier.size(20.dp))
                    }
                    Spacer(Modifier.width(10.dp))
                    Box(Modifier.weight(1f)) {
                        if (value.isEmpty()) Text(hint, color = pal.muted,
                            fontSize = 15.sp, fontFamily = MiraFont,
                            maxLines = 1)
                        inner()
                    }
                }
            })
        if (value.isNotEmpty()) {
            Box(Modifier.heightIn(min = 48.dp).clip(RoundedCornerShape(999.dp))
                .background(pal.sage)
                .miraClickable { onChange("") }
                .semantics { contentDescription = "Clear search" }
                .padding(horizontal = 14.dp), contentAlignment = Alignment.Center) {
                Text("Clear", color = pal.accentReadable, fontSize = 14.sp,
                    fontWeight = FontWeight.Bold)
            }
        }
    }
}

// ---------- bottom sheet ----------

/** Shared bottom card: handle, 20sp bold title, muted sub, scrollable body,
 *  Cancel row. Sheet surface follows theme/accent/AMOLED via palette. */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun MiraBottomSheet(title: String, sub: String? = null, onDismiss: () -> Unit,
                    showCancel: Boolean = true,
                    content: @Composable () -> Unit) {
    val pal = ddRememberPalette()
    val sheetContext = LocalContext.current
    ModalBottomSheet(
        // Scrim tap / swipe dismiss buzzes like every other tap;
        // button dismissals already buzzed via miraClickable and the
        // 90ms debounce stops any double (0.12.6).
        onDismissRequest = {
            try { UiKit.vibrate(sheetContext) } catch (_: Exception) {}
            onDismiss()
        },
        sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true),
        containerColor = pal.sheet,
        dragHandle = {
            Box(Modifier.padding(top = 14.dp, bottom = 4.dp).size(width = 44.dp, height = 5.dp)
                .clip(RoundedCornerShape(999.dp)).background(pal.outline))
        }
    ) {
        // 0.12.14: the sheet is its own dialog window; it votes
        // like the activity (held rate over a forced app, Auto
        // normally) so opening a sheet in a MiraHz popup cannot
        // drag the panel down either.
        val sheetView = LocalView.current
        androidx.compose.runtime.LaunchedEffect(sheetView) {
            while (true) {
                try {
                    val provider = sheetView.parent as?
                        androidx.compose.ui.window.DialogWindowProvider
                    if (provider != null) {
                        WindowRate.applyToWindow(
                            sheetContext, provider.window)
                    }
                } catch (_: Exception) {}
                kotlinx.coroutines.delay(700L)
            }
        }
        Column(Modifier.fillMaxWidth().heightIn(max = 640.dp).imePadding()
            .verticalScroll(rememberScrollState())
            .padding(start = 20.dp, end = 20.dp, bottom = 24.dp)) {
            Text(title, color = pal.text, fontSize = 20.sp, fontWeight = FontWeight.Bold)
            if (sub != null) Text(sub, color = pal.muted, fontSize = 13.sp,
                modifier = Modifier.padding(top = 4.dp, bottom = 6.dp))
            content()
            if (showCancel) Box(Modifier.fillMaxWidth().heightIn(min = 48.dp)
                    .clip(RoundedCornerShape(999.dp))
                    .miraClickable(role = Role.Button) { onDismiss() }
                    .padding(vertical = 14.dp),
                    contentAlignment = Alignment.Center) {
                Text("Cancel", color = pal.muted, fontSize = 15.sp,
                    textAlign = TextAlign.Center)
            }
        }
    }
}

@Composable
internal fun DdOptionRow(label: String, sub: String?, selected: Boolean,
                         pal: DdPalette, red: Boolean = false,
                         onClick: () -> Unit) {
    Row(Modifier.fillMaxWidth().padding(top = 10.dp).heightIn(min = 56.dp)
        .clip(RoundedCornerShape(22.dp))
        .background(if (selected) pal.sage else pal.cardInner)
        .then(if (selected) Modifier.border(2.dp, pal.accentC, RoundedCornerShape(22.dp))
              else Modifier)
        .semantics { this.selected = selected; role = Role.RadioButton }
        .miraClickable { onClick() }.padding(horizontal = 18.dp, vertical = 15.dp),
        verticalAlignment = Alignment.CenterVertically) {
        Column(Modifier.weight(1f)) {
            Text(label, color = if (red) ddErrorColor(pal) else pal.text,
                fontSize = 16.sp, fontWeight = FontWeight.Bold)
            if (sub != null) Text(sub, color = pal.muted, fontSize = 13.sp)
        }
        if (selected) Text("✓", color = pal.accentReadable, fontSize = 18.sp,
            fontWeight = FontWeight.Bold)
    }
}

/** Generic single-choice sheet. options: value to (label, sub). */
@Composable
fun MiraChoiceSheet(title: String, sub: String?,
                    options: List<Triple<String, String, String?>>,
                    current: String, onDismiss: () -> Unit,
                    onPick: (String) -> Unit) {
    val pal = ddRememberPalette()
    MiraBottomSheet(title, sub, onDismiss) {
        for ((value, label, desc) in options) {
            DdOptionRow(label, desc, value == current, pal) { onPick(value) }
        }
    }
}

/** Rate sheet: Auto / 60 / 90 / 120Hz (+144/165 on those panels). */
@Composable
fun RateChoiceSheet(title: String, currentHz: Int, onDismiss: () -> Unit,
                    onPick: (Int) -> Unit) {
    val context = androidx.compose.ui.platform.LocalContext.current
    MiraChoiceSheet(title, null,
        listOf(Triple("0", "Auto", "Display decides")) +
            miraRates(context).filter { it > 0 }
                .map { Triple(it.toString(), "${it}Hz", null) },
        currentHz.toString(), onDismiss) { onPick(it.toInt()) }
}

/** Red confirm bottom card. */
@Composable
fun MiraConfirmSheet(title: String, sub: String, confirmLabel: String,
                     onDismiss: () -> Unit, onConfirm: () -> Unit) {
    val pal = ddRememberPalette()
    MiraBottomSheet(title, sub, onDismiss) {
        Box(Modifier.fillMaxWidth().padding(top = 12.dp).heightIn(min = 56.dp)
            .clip(RoundedCornerShape(24.dp)).background(Color(0xFFB3261E))
            .miraClickable { onConfirm() }.padding(vertical = 16.dp),
            contentAlignment = Alignment.Center) {
            Text(confirmLabel, color = Color.White, fontSize = 16.sp,
                fontWeight = FontWeight.Bold)
        }
    }
}

// ---------- permission popup + engine sheets ----------

/** No permission -> option NOT selected, popup to the Permissions page. */
@Composable
fun PermissionNeededSheet(name: String, onDismiss: () -> Unit,
                          onOpenPermissions: () -> Unit) {
    val pal = ddRememberPalette()
    val needShizuku = if (name == "Shizuku")
        "Turn on Modify system settings (main rate writer, no Shizuku needed), " +
            "or use optional Shizuku/Wireless debugging.\n\n" else ""
    MiraBottomSheet("Permission needed: $name",
        needShizuku + name + " is not set up yet, so it cannot be selected. " +
            "Open the Permissions page to set it up, then come back and select it.",
        onDismiss) {
        Box(Modifier.fillMaxWidth().padding(top = 12.dp).heightIn(min = 56.dp)
            .clip(RoundedCornerShape(24.dp)).background(pal.accentC)
            .miraClickable { onOpenPermissions() }.padding(vertical = 16.dp),
            contentAlignment = Alignment.Center) {
            Text("Open Permissions", color = pal.onAccent, fontSize = 16.sp,
                fontWeight = FontWeight.Bold)
        }
    }
}

/**
 * Detection (Accessibility/Usage) or Writing (Modify/Wireless/Shizuku)
 * choice sheet, exact descriptions. Missing permission: not selected,
 * PermissionNeededSheet instead. Performed selection shows a pill.
 */
@Composable
fun EngineChoiceSheet(detection: Boolean, onDismiss: () -> Unit,
                      onOpenPermissions: () -> Unit, onDone: () -> Unit = {}) {
    val c = LocalContext.current
    val pal = ddRememberPalette()
    var needName by remember { mutableStateOf<String?>(null) }
    if (needName != null) {
        PermissionNeededSheet(needName!!, onDismiss = { needName = null; onDismiss() }) {
            needName = null; onDismiss(); onOpenPermissions()
        }
        return
    }
    val options = if (detection) listOf("accessibility", "usage")
        else listOf("modify", "wireless", "shizuku")
    MiraBottomSheet(
        if (detection) "Detection engine" else "Writing engine",
        "One detection permission + one writing permission is enough to run " +
            "MiraHz. Best battery: Accessibility detection + Modify writing.",
        onDismiss) {
        for (which in options) {
            val ready = if (detection) ddDetectionReady(c, which)
                else ddWriterReadyWhich(c, which)
            val selected = if (detection) which == ddDetectionChoice(c)
                else which == ddWriterChoice(c)
            val title = if (detection) ddDetectionLabel(which)
                else ddWriterLabel(which) + if (which == "modify") " (recommended)" else ""
            val desc = (when {
                detection && which == "accessibility" ->
                    "Instant app detection from Accessibility events. Fastest and best battery. Recommended."
                detection ->
                    "Checks the foreground app every half second. Slightly more battery than Accessibility."
                which == "wireless" ->
                    "Writes through this phone's local ADB shell after one-time pairing. No Shizuku, no computer. Wireless debugging turns off after restart or Wi-Fi change, then reconnects. Battery: medium."
                which == "shizuku" ->
                    "Writes through the Shizuku shell. Needs the Shizuku app running and MiraHz approved in it. Battery: medium."
                else ->
                    "Writes rates directly, instantly, no extra app running. Best battery saving."
            }) + if (ready) "\nPermission: ready" else "\nPermission needed - tap to set up"
            // Selected row: accent fill, on-accent text (exact Fix214 sheet).
            Row(Modifier.fillMaxWidth().padding(top = 10.dp).heightIn(min = 64.dp)
                .clip(RoundedCornerShape(24.dp))
                .background(if (selected) pal.accentC else pal.sage)
                .then(if (selected) Modifier
                      else Modifier.border(1.dp, pal.outline, RoundedCornerShape(24.dp)))
                .semantics { this.selected = selected; role = Role.RadioButton }
                .miraClickable {
                    if (!ready) {
                        EventLog.log(c, "I", "WriterChoice",
                            "${if (detection) "Detection" else "Writing"} engine not switched: " +
                                "${if (detection) ddDetectionLabel(which) else ddWriterLabel(which)} " +
                                "permission needed, popup to Permissions page")
                        needName = if (detection) ddDetectionLabel(which)
                            else ddWriterLabel(which)
                    } else if (detection) {
                        Prefs.ui(c).edit().putString("dr_active_engine", which).apply()
                        Engine.refresh(c)
                        EventLog.log(c, "I", "WriterChoice",
                            "Detection engine selected: ${ddDetectionLabel(which)}")
                        UiKit.pill(c, "Active engine: ${ddDetectionLabel(which)}")
                        onDone(); onDismiss()
                    } else {
                        Prefs.ui(c).edit().putString("dr_writer_engine", which).apply()
                        EventLog.log(c, "I", "WriterChoice",
                            "Writing engine selected: ${ddWriterLabel(which)}")
                        UiKit.pill(c, "Writing engine: ${ddWriterLabel(which)}")
                        if (which == "wireless") {
                            try { DravionWireless.connectAsyncUser(c) } catch (_: Exception) {}
                        }
                        Engine.refresh(c)
                        onDone(); onDismiss()
                    }
                }
                .padding(horizontal = 16.dp, vertical = 14.dp),
                verticalAlignment = Alignment.CenterVertically) {
                Column(Modifier.weight(1f)) {
                    Text(title, fontSize = 16.sp, fontWeight = FontWeight.Bold,
                        color = if (selected) pal.onAccent else pal.text)
                    Text(desc, fontSize = 13.sp,
                        color = if (selected) pal.onAccent else pal.muted,
                        modifier = Modifier.padding(top = 3.dp))
                }
                Text(if (selected) "✓" else "", fontSize = 20.sp,
                    fontWeight = FontWeight.Bold,
                    color = if (selected) pal.onAccent else pal.accentReadable,
                    modifier = Modifier.width(40.dp), textAlign = TextAlign.Center)
            }
        }
    }
}

// ---------- colour wheel ----------

internal fun ddRecentColors(c: Context): List<Int> {
    val raw = Prefs.stringSafe(Prefs.ui(c), "dr_recent_colors", "") ?: ""
    return raw.split(",").mapNotNull { s ->
        val t = s.trim()
        try { AndroidColor.parseColor(t) } catch (_: Exception) {
            t.toIntOrNull()
        }
    }.distinct().take(8)
}

internal fun ddRememberColor(c: Context, color: Int) {
    val list = (listOf(color) + ddRecentColors(c)).distinct().take(8)
    Prefs.ui(c).edit()
        .putString("dr_recent_colors", list.joinToString(",") { ddHex(it) }).apply()
}

/**
 * Colour-wheel picker: HSV wheel (hue/saturation) + brightness slider, hex
 * entry, quick-picks #ABFF19 / #0042FF, recents, Apply / Cancel.
 */
@Composable
fun ColourPickerSheet(initial: Int, title: String = "Custom colour",
                      onDismiss: () -> Unit, onApply: (Int) -> Unit) {
    val c = LocalContext.current
    val pal = ddRememberPalette()
    val hsv0 = FloatArray(3).also { AndroidColor.colorToHSV(initial, it) }
    var hue by rememberSaveable { mutableFloatStateOf(hsv0[0]) }
    var sat by rememberSaveable { mutableFloatStateOf(hsv0[1]) }
    var value by rememberSaveable { mutableFloatStateOf(hsv0[2]) }
    var hexText by rememberSaveable { mutableStateOf(ddHex(initial)) }
    fun current(): Int = AndroidColor.HSVToColor(floatArrayOf(hue, sat, value))
    fun syncHex() { hexText = ddHex(current()) }

    MiraBottomSheet(title,
        "Drag on the wheel for hue and saturation. Choosing a colour turns off Dynamic Colors.",
        onDismiss, showCancel = false) {
        // Wheel
        Box(Modifier.fillMaxWidth(), contentAlignment = Alignment.Center) {
            Canvas(Modifier.size(248.dp)
                .semantics {
                    contentDescription = "Colour wheel"
                    stateDescription = ddHex(current())
                    setProgress { target ->
                        hue = (target * 360f).coerceIn(0f, 360f); syncHex(); true
                    }
                    progressBarRangeInfo = ProgressBarRangeInfo(hue / 360f, 0f..1f)
                }
                .pointerInput(Unit) {
                    detectTapGestures { off ->
                        val cx = size.width / 2f; val cy = size.height / 2f
                        val dx = off.x - cx; val dy = off.y - cy
                        val dist = sqrt(dx * dx + dy * dy) / cx
                        if (dist <= 1.05f) {
                            var deg = Math.toDegrees(atan2(dy.toDouble(), dx.toDouble())).toFloat()
                            if (deg < 0) deg += 360f
                            hue = deg; sat = dist.coerceIn(0f, 1f); syncHex()
                            try { UiKit.vibrateTick(c) } catch (_: Exception) {}
                        }
                    }
                }
                .pointerInput(Unit) {
                    detectDragGestures { change, _ ->
                        change.consume()
                        val cx = size.width / 2f; val cy = size.height / 2f
                        val dx = change.position.x - cx; val dy = change.position.y - cy
                        val dist = sqrt(dx * dx + dy * dy) / cx
                        var deg = Math.toDegrees(atan2(dy.toDouble(), dx.toDouble())).toFloat()
                        if (deg < 0) deg += 360f
                        // Tick only when the hue step (10 degree sector)
                        // changes, never per pixel (0.12.6).
                        if ((deg / 10f).toInt() != (hue / 10f).toInt()) {
                            try { UiKit.vibrateTick(c) } catch (_: Exception) {}
                        }
                        hue = deg; sat = dist.coerceIn(0f, 1f); syncHex()
                    }
                }) {
                val r = size.minDimension / 2f
                val hues = (0..12).map {
                    Color(AndroidColor.HSVToColor(floatArrayOf(it * 30f, 1f, value)))
                }
                drawCircle(Brush.sweepGradient(hues), radius = r)
                drawCircle(
                    Brush.radialGradient(
                        listOf(Color.White.copy(alpha = 0.95f), Color.White.copy(alpha = 0f))),
                    radius = r)
                val rad = Math.toRadians(hue.toDouble())
                val tx = center.x + (cos(rad) * sat * r).toFloat()
                val ty = center.y + (sin(rad) * sat * r).toFloat()
                drawCircle(Color.White, radius = 16.dp.toPx() / 2f + 4f,
                    center = Offset(tx, ty))
                drawCircle(Color(current()), radius = 16.dp.toPx() / 2f,
                    center = Offset(tx, ty))
            }
        }
        // Preview + hex + RGB
        val col = current()
        Row(Modifier.fillMaxWidth().padding(top = 14.dp, bottom = 6.dp),
            verticalAlignment = Alignment.CenterVertically) {
            Box(Modifier.size(52.dp).clip(CircleShape).background(Color(col))
                .border(2.dp, pal.outline, CircleShape))
            Box(Modifier.weight(1f).padding(start = 12.dp).height(52.dp)
                .clip(RoundedCornerShape(16.dp)).background(pal.cardInner)
                .border(1.dp, pal.outline, RoundedCornerShape(16.dp)),
                contentAlignment = Alignment.Center) {
                BasicTextField(hexText, { raw ->
                    // Keep partial typing intact; apply only complete hex
                    // (#RGB / RRGGBB / #RRGGBB / AARRGGBB) (bug 41).
                    hexText = raw.uppercase()
                        .filter { it == '#' || it in "0123456789ABCDEF" }.take(9)
                    ddParseHex(hexText)?.let { parsed ->
                        val out = FloatArray(3); AndroidColor.colorToHSV(parsed, out)
                        hue = out[0]; sat = out[1]; value = out[2]
                    }
                }, singleLine = true,
                    textStyle = TextStyle(color = pal.text, fontSize = 16.sp,
                        fontFamily = MiraFont, textAlign = TextAlign.Center),
                    cursorBrush = SolidColor(pal.accentReadable),
                    keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Ascii),
                    modifier = Modifier.fillMaxWidth()
                        .heightIn(min = 52.dp).miraTapHapticObserve()
                        .miraNoAutofocus(),
                    decorationBox = { inner ->
                        Box(Modifier.fillMaxWidth()
                            .padding(horizontal = 12.dp),
                            contentAlignment = Alignment.Center) { inner() }
                    })
            }
            Text("R${AndroidColor.red(col)}\nG${AndroidColor.green(col)}\nB${AndroidColor.blue(col)}",
                color = pal.muted, fontSize = 12.sp, fontFamily = MiraFont,
                modifier = Modifier.padding(start = 12.dp))
        }
        if (hexText.isNotEmpty() && ddParseHex(hexText) == null) {
            Text("Enter a hex colour like #ABFF19", color = ddErrorColor(pal),
                fontSize = 12.sp, modifier = Modifier.padding(top = 6.dp))
        }
        Text("Brightness", color = pal.muted, fontSize = 12.sp,
            fontWeight = FontWeight.Bold, modifier = Modifier.padding(top = 10.dp))
        DdSlider(value, 0f..1f, pal, label = "Brightness",
            valueLabel = { "${(it * 100).roundToInt()}%" },
            fillColor = Color(col), trackColor = pal.outline.copy(alpha = 0.5f),
            onValueChange = { value = it.coerceIn(0f, 1f); syncHex() })
        Text("Quick picks and recent colours", color = pal.muted, fontSize = 12.sp,
            fontWeight = FontWeight.Bold, modifier = Modifier.padding(top = 10.dp))
        Row(Modifier.fillMaxWidth().horizontalScroll(rememberScrollState())
            .padding(top = 6.dp, bottom = 4.dp),
            horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            val swatches = (listOf(0xFFABFF19.toInt(), 0xFF0042FF.toInt()) +
                ddRecentColors(c)).distinct().take(10)
            for (sw in swatches) {
                Box(Modifier.size(48.dp).clip(CircleShape).background(Color(sw))
                    .border(2.dp, pal.outline, CircleShape)
                    .miraClickable {
                        val out = FloatArray(3); AndroidColor.colorToHSV(sw, out)
                        hue = out[0]; sat = out[1]; value = out[2]
                        syncHex()
                    }
                    .semantics {
                        contentDescription = "Colour ${ddHex(sw)}"
                        this.selected = sw == col; role = Role.RadioButton
                    },
                    contentAlignment = Alignment.Center) {
                    if (sw == col) Text("✓", color = Color(ddOnColor(sw)),
                        fontSize = 18.sp, fontWeight = FontWeight.Bold)
                }
            }
        }
        Row(Modifier.fillMaxWidth().padding(top = 14.dp),
            horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            Box(Modifier.weight(1f).heightIn(min = 52.dp)
                .clip(RoundedCornerShape(999.dp)).background(pal.cardInner)
                .miraClickable {
                    onDismiss()
                }.padding(vertical = 14.dp), contentAlignment = Alignment.Center) {
                Text("Cancel", color = pal.muted, fontSize = 16.sp,
                    fontWeight = FontWeight.Bold)
            }
            Box(Modifier.weight(1f).heightIn(min = 52.dp)
                .clip(RoundedCornerShape(999.dp)).background(Color(col))
                .miraClickable {
                    ddRememberColor(c, col)
                    onApply(col)
                }.padding(vertical = 14.dp), contentAlignment = Alignment.Center) {
                Text("Apply", color = Color(ddOnColor(col)), fontSize = 16.sp,
                    fontWeight = FontWeight.Bold)
            }
        }
    }
}

// ---------- backup sheet ----------

/** Backup bottom card: Backup / Restore picker rows. */
@Composable
fun BackupChoiceSheet(onDismiss: () -> Unit) {
    val c = LocalContext.current
    val pal = ddRememberPalette()
    MiraBottomSheet("Backup and restore",
        "Save or load a settings file. Sections in the file replace current " +
            "values; missing sections are kept.", onDismiss) {
        DdOptionRow("Backup",
            "Save per-app, categories, appearance, settings and rules to a JSON file",
            false, pal) {
            val a = c.ddActivity(); onDismiss()
            if (a != null) Backup.startExport(a)
            else UiKit.pill(c, "Backup failed: no file picker")
        }
        DdOptionRow("Restore", "Load a MiraHz backup JSON file", false, pal) {
            val a = c.ddActivity(); onDismiss()
            if (a != null) Backup.startImport(a)
            else UiKit.pill(c, "Restore failed: no file picker")
        }
    }
}

/** Entry for Backup.showSheet(Activity): dialog hosting the Compose sheet. */
fun showBackupSheet(activity: Activity) {
    try {
        val dialog = Dialog(activity)
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE)
        val composeView = ComposeView(activity)
        if (activity is ComponentActivity) {
            composeView.setViewTreeLifecycleOwner(activity)
            composeView.setViewTreeSavedStateRegistryOwner(activity)
        }
        composeView.setContent {
            MiraTheme {
                BackupChoiceSheet { dialog.dismiss() }
            }
        }
        dialog.setContentView(composeView)
        dialog.window?.apply {
            setBackgroundDrawableResource(android.R.color.transparent)
            setDimAmount(0.45f)
            setLayout(WindowManager.LayoutParams.MATCH_PARENT,
                WindowManager.LayoutParams.WRAP_CONTENT)
            setGravity(android.view.Gravity.BOTTOM)
        }
        WindowRate.applyToWindow(activity, dialog.window)
        dialog.setCanceledOnTouchOutside(true)
        dialog.setOnCancelListener {
            try { UiKit.vibrate(activity) } catch (_: Exception) {}
        }
        dialog.show()
    } catch (e: Exception) {
        EventLog.log(activity, "E", "Backup", "backup sheet failed ${e.message}")
        UiKit.pill(activity, "Could not open Backup")
    }
}
