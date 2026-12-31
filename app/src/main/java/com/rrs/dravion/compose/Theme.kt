package com.rrs.dravion.compose

import android.app.Activity
import android.content.Context
import android.content.ContextWrapper
import android.content.SharedPreferences
import android.graphics.Color as AndroidColor
import android.view.View
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.animateDpAsState
import androidx.compose.animation.core.snap
import androidx.compose.animation.core.spring
import androidx.compose.animation.core.tween
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.Indication
import androidx.compose.foundation.clickable
import androidx.compose.foundation.combinedClickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.IndicationNodeFactory
import androidx.compose.foundation.LocalIndication
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.gestures.waitForUpOrCancellation
import androidx.compose.foundation.selection.toggleable
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ProvideTextStyle
import androidx.compose.material3.ripple
import androidx.compose.material3.Shapes
import androidx.compose.material3.Typography
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.SideEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.withFrameNanos
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.graphics.drawscope.ContentDrawScope
import androidx.compose.ui.node.DelegatableNode
import androidx.compose.ui.node.DrawModifierNode
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusProperties
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.InputMode
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.platform.LocalInputModeManager
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.onClick
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.rrs.dravion.Prefs
import com.rrs.dravion.R
import com.rrs.dravion.ui.UiKit

/**
 * MiraHz Compose theme. Exact palette comes from the Java UiKit.palette()
 * contract: int[] {bg, card, cardInner, sage, text, muted, primary,
 * onPrimary, outline, dock, sheet} — Light / Dark / AMOLED + accent
 * (#ABFF19 / #0042FF quick-picks, custom, Dynamic) all resolved there.
 * Olive identity, no frosted glass, 48dp targets.
 */
data class MiraColors(
    val bg: Color,
    val card: Color,
    val cardInner: Color,
    val sage: Color,
    val text: Color,
    val muted: Color,
    val primary: Color,
    val onPrimary: Color,
    val outline: Color,
    val dock: Color,
    val sheet: Color,
    val accent: Color,
    val accentReadable: Color,
    val onAccent: Color,
    val dark: Boolean,
    val amoled: Boolean,
    val glowDp: Int = 6,
    val rippleEnabled: Boolean = true,
    val animScale: Float = 1f
)

val LocalMiraColors = staticCompositionLocalOf<MiraColors> {
    error("MiraTheme missing")
}

/** MiraSoft Rounded (res/font), the only app font (0.11.5). */
val MiraFont: FontFamily = FontFamily(
    Font(R.font.mirasoft_regular, FontWeight.Normal),
    Font(R.font.mirasoft_medium, FontWeight.Medium),
    Font(R.font.mirasoft_semibold, FontWeight.SemiBold),
    Font(R.font.mirasoft_bold, FontWeight.Bold)
)

/** Page-title font: MiraSoft Bold (old title font deleted). */
val MiraTitleFont: FontFamily = FontFamily(
    Font(R.font.mirasoft_bold, FontWeight.Bold)
)

/** Label font: MiraSoft (old mono font deleted; name kept for call sites). */
val MiraMonoFont: FontFamily = FontFamily(
    Font(R.font.mirasoft_regular, FontWeight.Normal),
    Font(R.font.mirasoft_medium, FontWeight.Medium),
    Font(R.font.mirasoft_semibold, FontWeight.SemiBold)
)

/** WCAG relative luminance, for the accent contrast guard (bug 16). */
fun miraRelLum(color: Int): Double {
    fun ch(v: Int): Double {
        val x = v / 255.0
        return if (x <= 0.03928) x / 12.92 else Math.pow((x + 0.055) / 1.055, 2.4)
    }
    return 0.2126 * ch(AndroidColor.red(color)) +
        0.7152 * ch(AndroidColor.green(color)) +
        0.0722 * ch(AndroidColor.blue(color))
}

fun miraContrast(a: Int, b: Int): Double {
    val la = miraRelLum(a); val lb = miraRelLum(b)
    return (maxOf(la, lb) + 0.05) / (minOf(la, lb) + 0.05)
}

/** Glyph colour on a raw accent fill: whichever of black/white reads best,
 *  so white/black custom accents never hide their glyph (bugs 16/46). */
fun miraOnColor(bg: Int): Int {
    val darkGlyph = AndroidColor.rgb(0x17, 0x1C, 0x11)
    return if (miraContrast(darkGlyph, bg) >= miraContrast(AndroidColor.WHITE, bg))
        darkGlyph else AndroidColor.WHITE
}

/** Exact UiKit blend (ColorSliderView.blend). */
fun miraBlend(a: Int, b: Int, f: Float): Int {
    fun ch(x: Int, y: Int) = (x + (y - x) * f).toInt().coerceIn(0, 255)
    return AndroidColor.rgb(
        ch(AndroidColor.red(a), AndroidColor.red(b)),
        ch(AndroidColor.green(a), AndroidColor.green(b)),
        ch(AndroidColor.blue(a), AndroidColor.blue(b))
    )
}

/**
 * The one readable accent token (bug 16): every icon/text tint uses this,
 * raw accent is only for fills with an onAccent glyph. Starts from the
 * UiKit.accentReadable formula, then blends toward black (Light) or white
 * (Dark/AMOLED) until it clears 4.5:1 against the page background, so
 * custom/Dynamic/white/black accents stay visible in every theme.
 */
fun miraAccentReadableInt(accent: Int, dark: Boolean, bg: Int): Int {
    val lum = (0.299 * AndroidColor.red(accent) + 0.587 * AndroidColor.green(accent) +
        0.114 * AndroidColor.blue(accent)) / 255.0
    var out = when {
        !dark && lum > 0.55 -> miraBlend(accent, AndroidColor.rgb(0x2E, 0x40, 0x10), 0.55f)
        dark && lum < 0.25 -> miraBlend(accent, AndroidColor.WHITE, 0.45f)
        else -> accent
    }
    val target = if (dark) AndroidColor.WHITE else AndroidColor.BLACK
    var steps = 0
    while (miraContrast(out, bg) < 4.5 && steps < 24) {
        out = miraBlend(out, target, 0.12f)
        steps++
    }
    return out
}

fun miraAccentReadable(c: Context): Int {
    val p = UiKit.palette(c)
    val bg = if (p.size > 0) p[0] else if (UiKit.isDark(c)) 0xFF10130D.toInt()
        else 0xFFF3F5EC.toInt()
    return miraAccentReadableInt(UiKit.accent(c), UiKit.isDark(c), bg)
}

/** Default glow is clearly visible, not a hint (bug 45). */
fun miraGlowDp(c: Context): Int =
    if (!Prefs.boolSafe(c, "dr_motion_fx", true)) 0
    else when (Prefs.stringSafe(Prefs.ui(c), "dr_shadow_level", "subtle")) {
        "off" -> 0; "strong" -> 10; "glow" -> 16; else -> 6
    }

/** Animation Intensity + Motion effects, read live in Compose (bug 38). */
fun miraAnimScale(c: Context): Float {
    if (!Prefs.boolSafe(c, "dr_motion_fx", true)) return 0f
    return when (Prefs.stringSafe(Prefs.ui(c), "dr_animation", "medium")) {
        "low" -> 0.5f; "high" -> 1.6f; else -> 1f
    }
}

fun miraRippleEnabled(c: Context): Boolean =
    Prefs.boolSafe(c, "dr_ripple_fx", true)

/**
 * Custom/Dynamic accent tints the whole palette (bg/card/dock/sheet/sage),
 * not just buttons (bug 46). AMOLED bg/sheet stay pure black. Near-white
 * or near-black accents skip tinting (the contrast guard keeps them
 * visible on the neutral olive palette instead of washing it out).
 */
fun miraTintPalette(p: IntArray, accent: Int, dark: Boolean, amoled: Boolean,
                    customOrDynamic: Boolean): IntArray {
    if (!customOrDynamic || p.size < 11) return p
    val lum = miraRelLum(accent)
    if (lum > 0.92 || lum < 0.004) return p
    val out = p.copyOf()
    fun tint(i: Int, f: Float) { out[i] = miraBlend(out[i], accent, f) }
    if (dark) {
        if (!amoled) tint(0, 0.07f)
        tint(1, 0.18f); tint(2, 0.22f); tint(3, 0.30f)
        tint(8, 0.30f); tint(9, if (amoled) 0.06f else 0.14f)
        if (!amoled) tint(10, 0.18f)
    } else {
        tint(0, 0.08f); tint(1, 0.14f); tint(2, 0.16f); tint(3, 0.28f)
        tint(8, 0.25f); tint(9, 0.12f); tint(10, 0.14f)
    }
    // Muted subtitle must stay >=4.5:1 on the tinted inner/card surface
    // even for strong custom accents (0.12.6 Chowkidar F3): blend it
    // toward the text colour until it clears the bar.
    var guard = 0
    while ((miraContrast(out[5], out[2]) < 4.5 ||
            miraContrast(out[5], out[1]) < 4.5) && guard < 24) {
        out[5] = miraBlend(out[5], out[4], 0.15f)
        guard++
    }
    // Primary follows the readable accent so nothing stays olive (bug 16).
    out[6] = miraAccentReadableInt(accent, dark, out[0])
    out[7] = miraOnColor(out[6])
    return out
}

fun miraCustomOrDynamic(c: Context): Boolean {
    if (Prefs.boolSafe(c, "dr_dynamic", false)) return true
    val name = Prefs.stringSafe(Prefs.ui(c), "dr_accent", "lime") ?: "lime"
    return name == "custom" || name.startsWith("#")
}

fun miraColors(c: Context): MiraColors {
    val accentRaw = UiKit.accent(c)
    val p = miraTintPalette(UiKit.palette(c), accentRaw, UiKit.isDark(c),
        UiKit.isAmoled(c), miraCustomOrDynamic(c))
    fun col(i: Int, fallback: Int): Color = Color(if (i < p.size) p[i] else fallback)
    val accent = accentRaw
    return MiraColors(
        bg = col(0, 0xFFF3F5EC.toInt()),
        card = col(1, 0xFFE7EDDB.toInt()),
        cardInner = col(2, 0xFFEFF3E1.toInt()),
        sage = col(3, 0xFFDDE8CE.toInt()),
        text = col(4, 0xFF171C11.toInt()),
        muted = col(5, 0xFF5F6656.toInt()),
        primary = col(6, 0xFF4F6430.toInt()),
        onPrimary = col(7, 0xFFFFFFFF.toInt()),
        outline = col(8, 0xFFC4CCB6.toInt()),
        dock = col(9, 0xFFE9EBE0.toInt()),
        sheet = col(10, 0xFFE7EDDB.toInt()),
        accent = Color(accent),
        accentReadable = Color(miraAccentReadableInt(accent, UiKit.isDark(c),
            if (p.size > 0) p[0] else 0xFFF3F5EC.toInt())),
        onAccent = Color(miraOnColor(accent)),
        dark = UiKit.isDark(c),
        amoled = UiKit.isAmoled(c),
        glowDp = miraGlowDp(c),
        rippleEnabled = miraRippleEnabled(c),
        animScale = miraAnimScale(c)
    )
}

private fun activityOf(c: Context): Activity? {
    var ctx: Context? = c
    while (ctx is ContextWrapper) {
        if (ctx is Activity) return ctx
        ctx = ctx.baseContext
    }
    return ctx as? Activity
}

/**
 * App theme. Re-reads the palette live when appearance prefs change
 * (dr_theme / dr_accent / dr_accent_custom / dr_dynamic / dr_amoled), so a
 * theme or accent pick in Settings applies without losing screen state.
 * Status/navigation bars are immersive/transparent (0.12.2): the
 * accent-tinted page background flows under them on every screen.
 */
@Composable
fun MiraTheme(content: @Composable () -> Unit) {
    val context = LocalContext.current
    var tick by remember { mutableIntStateOf(0) }
    DisposableEffect(context) {
        val prefs = Prefs.ui(context)
        val listener = SharedPreferences.OnSharedPreferenceChangeListener { _, key ->
            if (key == null || key == "dr_theme" || key == "appearance_mode" ||
                key == "dr_accent" || key == "dr_accent_custom" ||
                key == "dr_dynamic" || key == "dr_amoled" ||
                key == "dr_shadow_level" || key == "dr_motion_fx" ||
                key == "dr_ripple_fx" || key == "dr_animation"
            ) tick++
        }
        prefs.registerOnSharedPreferenceChangeListener(listener)
        onDispose { prefs.unregisterOnSharedPreferenceChangeListener(listener) }
    }
    val colors = remember(tick, context) { miraColors(context) }

    SideEffect {
        val a = activityOf(context) ?: return@SideEffect
        try {
            // 0.12.2 immersive: transparent bars, page bg (accent-tinted)
            // flows under them on every screen; icons follow dark/light.
            a.window.setDecorFitsSystemWindows(false)
            a.window.statusBarColor = AndroidColor.TRANSPARENT
            a.window.navigationBarColor = AndroidColor.TRANSPARENT
            a.window.isStatusBarContrastEnforced = false
            a.window.isNavigationBarContrastEnforced = false
            @Suppress("DEPRECATION")
            var flags = a.window.decorView.systemUiVisibility
            flags = if (colors.dark) flags and View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR.inv()
            else flags or View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR
            flags = if (colors.dark) flags and View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR.inv()
            else flags or View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR
            @Suppress("DEPRECATION")
            a.window.decorView.systemUiVisibility = flags
        } catch (_: Exception) {
        }
    }

    val scheme = if (colors.dark) {
        darkColorScheme(
            primary = colors.accent, onPrimary = colors.onAccent,
            primaryContainer = colors.sage, onPrimaryContainer = colors.text,
            secondary = colors.accentReadable, onSecondary = colors.bg,
            background = colors.bg, onBackground = colors.text,
            surface = colors.card, onSurface = colors.text,
            surfaceVariant = colors.cardInner, onSurfaceVariant = colors.muted,
            outline = colors.outline, outlineVariant = colors.outline
        )
    } else {
        lightColorScheme(
            primary = colors.accent, onPrimary = colors.onAccent,
            primaryContainer = colors.sage, onPrimaryContainer = colors.text,
            secondary = colors.accentReadable, onSecondary = colors.bg,
            background = colors.bg, onBackground = colors.text,
            surface = colors.card, onSurface = colors.text,
            surfaceVariant = colors.cardInner, onSurfaceVariant = colors.muted,
            outline = colors.outline, outlineVariant = colors.outline
        )
    }
    val type = Typography(
        displayLarge = TextStyle(fontFamily = MiraTitleFont, fontWeight = FontWeight.Bold, fontSize = 32.sp, letterSpacing = (-0.64).sp),
        displayMedium = TextStyle(fontFamily = MiraTitleFont, fontWeight = FontWeight.Bold, fontSize = 28.sp),
        displaySmall = TextStyle(fontFamily = MiraTitleFont, fontWeight = FontWeight.Bold, fontSize = 24.sp),
        headlineLarge = TextStyle(fontFamily = MiraFont, fontWeight = FontWeight.Bold, fontSize = 22.sp),
        headlineMedium = TextStyle(fontFamily = MiraFont, fontWeight = FontWeight.Bold, fontSize = 20.sp),
        headlineSmall = TextStyle(fontFamily = MiraFont, fontWeight = FontWeight.Bold, fontSize = 18.sp),
        titleLarge = TextStyle(fontFamily = MiraFont, fontWeight = FontWeight.Bold, fontSize = 18.sp, letterSpacing = (-0.18).sp),
        titleMedium = TextStyle(fontFamily = MiraFont, fontWeight = FontWeight.Bold, fontSize = 16.sp),
        titleSmall = TextStyle(fontFamily = MiraFont, fontWeight = FontWeight.Bold, fontSize = 14.sp),
        bodyLarge = TextStyle(fontFamily = MiraFont, fontWeight = FontWeight.Normal, fontSize = 16.sp),
        bodyMedium = TextStyle(fontFamily = MiraFont, fontWeight = FontWeight.Normal, fontSize = 14.sp),
        bodySmall = TextStyle(fontFamily = MiraFont, fontWeight = FontWeight.Normal, fontSize = 12.sp),
        labelLarge = TextStyle(fontFamily = MiraFont, fontWeight = FontWeight.Bold, fontSize = 14.sp),
        labelMedium = TextStyle(fontFamily = MiraMonoFont, fontWeight = FontWeight.Normal, fontSize = 11.sp, letterSpacing = 0.88.sp),
        labelSmall = TextStyle(fontFamily = MiraFont, fontWeight = FontWeight.Bold, fontSize = 10.sp)
    )
    val noRipple = remember {
        object : IndicationNodeFactory {
            override fun create(
                interactionSource: androidx.compose.foundation.interaction.InteractionSource
            ): DelegatableNode = object : Modifier.Node(), DrawModifierNode {
                override fun ContentDrawScope.draw() { drawContent() }
            }
            override fun equals(other: Any?): Boolean = other === this
            override fun hashCode(): Int = System.identityHashCode(this)
        }
    }
    val indication: Indication = if (colors.rippleEnabled)
        ripple(color = colors.accentReadable) else noRipple
    CompositionLocalProvider(
        LocalMiraColors provides colors,
        LocalIndication provides indication
    ) {
        MaterialTheme(
            colorScheme = scheme,
            typography = type,
            shapes = Shapes(
                extraSmall = RoundedCornerShape(12.dp),
                small = RoundedCornerShape(16.dp),
                medium = RoundedCornerShape(20.dp),
                large = RoundedCornerShape(24.dp),
                extraLarge = RoundedCornerShape(36.dp)
            ),
        ) {
            ProvideTextStyle(TextStyle(fontFamily = MiraFont)) { content() }
        }
    }
}


/**
 * The one tap-haptic clickable for the whole UI (0.12.6): identical to
 * Modifier.clickable, plus one light buzz through UiKit.vibrate (which
 * respects the Click vibrations switch + strength and debounces nested
 * taps). Every row/card/chip/tab/button uses this, never a raw clickable.
 */
@Composable
fun Modifier.miraClickable(
    enabled: Boolean = true,
    onClickLabel: String? = null,
    role: Role? = null,
    interactionSource: MutableInteractionSource? = null,
    indication: Indication? = null,
    useDefaultIndication: Boolean = true,
    onClick: () -> Unit
): Modifier {
    val context = LocalContext.current
    val defaultSrc = remember { MutableInteractionSource() }
    val src = interactionSource ?: defaultSrc
    val ind = if (useDefaultIndication) LocalIndication.current else indication
    return this.clickable(
        interactionSource = src, indication = ind, enabled = enabled,
        onClickLabel = onClickLabel, role = role
    ) {
        onClick()
        try { UiKit.vibrate(context) } catch (_: Exception) {}
    }
}

@OptIn(ExperimentalFoundationApi::class)
@Composable
fun Modifier.miraCombinedClickable(
    enabled: Boolean = true,
    onClickLabel: String? = null,
    role: Role? = null,
    onLongClickLabel: String? = null,
    onLongClick: (() -> Unit)? = null,
    onClick: () -> Unit
): Modifier {
    val context = LocalContext.current
    return this.combinedClickable(
        enabled = enabled, onClickLabel = onClickLabel, role = role,
        onLongClickLabel = onLongClickLabel,
        onLongClick = onLongClick?.let { lc ->
            { lc(); try { UiKit.vibrate(context) } catch (_: Exception) {} }
        }
    ) {
        onClick()
        try { UiKit.vibrate(context) } catch (_: Exception) {}
    }
}

/**
 * Tap haptic for surfaces that are not clickables (text fields):
 * observes the tap without consuming it, so focus/cursor still work,
 * and buzzes once on release if the finger stayed put (0.12.6).
 */
@Composable
fun Modifier.miraTapHapticObserve(): Modifier {
    val context = LocalContext.current
    return this.pointerInput(Unit) {
        awaitPointerEventScope {
            while (true) {
                val down = awaitFirstDown(requireUnconsumed = false)
                val up = waitForUpOrCancellation()
                if (up != null) {
                    val dx = up.position.x - down.position.x
                    val dy = up.position.y - down.position.y
                    if (dx * dx + dy * dy < 40f * 40f) {
                        try { UiKit.vibrate(context) } catch (_: Exception) {}
                    }
                }
            }
        }
    }
}

/**
 * 0.12.12 floating pill touch block: header/dock pills float
 * over scrolling content, so taps on the pill surface itself
 * must not fall through to the item behind it. Children (tabs,
 * search field, buttons) still get their taps first - this
 * only consumes what reaches the pill in the Main pass.
 */
@Composable
fun Modifier.miraBlockTouches(): Modifier =
    this.pointerInput(Unit) {
        awaitPointerEventScope {
            while (true) {
                awaitPointerEvent().changes.forEach { it.consume() }
            }
        }
    }

/**
 * 0.12.13 no-autofocus guard for every text field (search bars,
 * hex, animation value). The keyboard must open only when the
 * user taps the field (or activates it through accessibility /
 * a hardware keyboard), never by itself on page open, tab
 * switch or rotation.
 *
 * 0.12.12 crashed on launch (StackOverflowError, user log
 * 2026-12-31 17:46): its guard called clearFocus(true) inside
 * onFocusChanged. Clearing the only focusable node makes
 * Android rootViewRequestFocus() immediately re-focus that same
 * field, the guard cleared again, and the two recursed until
 * the stack died. So this guard NEVER clears focus and never
 * fights a focus gain after the fact. Instead the field simply
 * cannot take focus at all (focusProperties canFocus = false)
 * until the user shows intent:
 *  - a pointer down on the field (Initial pass, before the
 *    field handles the tap) unlocks it and requests focus once
 *    the unlock has composed (bounded frame retries, then it
 *    gives up - no loop is possible, each retry is a frame);
 *  - a TalkBack double-tap is a semantics click with no pointer
 *    event, so the merged semantics onClick unlocks + requests
 *    the same way;
 *  - hardware-keyboard input mode unlocks without requesting,
 *    so Tab navigation can reach the field.
 * There is no time-based unlock: after any delay the field
 * would again be the first focusable node and a window-focus
 * regain could pop the keyboard without a tap. Unlock state is
 * plain remember (never saved), so rotation / process death /
 * tab switch (new composition) always starts locked. While
 * locked the field still renders, shows its value and stays in
 * the accessibility tree; only input focus is refused.
 * onFocusChanged only reports state - it must never call
 * clearFocus/requestFocus (that was the crash). Clear pill,
 * IME Search action and typing are untouched.
 */
@Composable
fun Modifier.miraNoAutofocus(
    onFocusedChange: (Boolean) -> Unit = {}
): Modifier {
    val keyboard = LocalSoftwareKeyboardController.current
    val inputMode = LocalInputModeManager.current
    val focusRequester = remember { FocusRequester() }
    var unlocked by remember {
        mutableStateOf(inputMode.inputMode == InputMode.Keyboard)
    }
    var focused by remember { mutableStateOf(false) }
    var requestPending by remember { mutableStateOf(false) }
    // Hardware keyboard: unlock (never request) so Tab can land.
    LaunchedEffect(inputMode.inputMode) {
        if (inputMode.inputMode == InputMode.Keyboard) unlocked = true
    }
    // One bounded focus request after a tap / accessibility
    // click unlock. Retries are per-frame (never synchronous
    // recursion) and capped; if focus never lands the field
    // simply stays unfocused and the next tap tries again.
    LaunchedEffect(requestPending) {
        if (requestPending) {
            var tries = 0
            while (!focused && tries < 30) {
                try { focusRequester.requestFocus() }
                catch (_: Exception) {}
                if (!focused) withFrameNanos { }
                tries++
            }
            if (focused) {
                try { keyboard?.show() } catch (_: Exception) {}
            }
            requestPending = false
        }
    }
    return this
        .pointerInput(Unit) {
            awaitPointerEventScope {
                while (true) {
                    val event = awaitPointerEvent(PointerEventPass.Initial)
                    if (event.changes.any { it.pressed }) {
                        if (!unlocked) {
                            unlocked = true
                            requestPending = true
                        } else if (focused) {
                            // Already focused but keyboard was
                            // dismissed (Back): a fresh tap must
                            // bring it back.
                            try { keyboard?.show() }
                            catch (_: Exception) {}
                        }
                    }
                }
            }
        }
        .focusProperties { canFocus = unlocked }
        .focusRequester(focusRequester)
        .onFocusChanged { state ->
            focused = state.isFocused
            onFocusedChange(state.isFocused)
        }
        .semantics(mergeDescendants = true) {
            onClick {
                if (!unlocked) unlocked = true
                requestPending = true
                true
            }
        }
}

/**
 * The one jelly/metaball switch (exact UiKit jelly drawables):
 * 58x34dp pill track, accent when on, white thumb that elongates towards
 * the other side while toggling (340ms). 48dp touch target.
 */
@Composable
fun MiraJellySwitch(
    checked: Boolean,
    onCheckedChange: ((Boolean) -> Unit)?,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    contentDescription: String? = null
) {
    val colors = LocalMiraColors.current
    val contextForHaptic = LocalContext.current
    val stretch = remember { Animatable(0f) }
    var first by remember { androidx.compose.runtime.mutableStateOf(true) }
    LaunchedEffect(checked) {
        if (first) {
            first = false
        } else if (colors.animScale <= 0f) {
            stretch.snapTo(0f)
        } else {
            stretch.snapTo(1f)
            stretch.animateTo(0f, tween((340 * colors.animScale).toInt().coerceAtLeast(1)))
        }
    }
    val thumbX by animateDpAsState(
        targetValue = if (checked) 30.dp else 2.dp,
        // Animations & effects OFF: thumb snaps, no spring frames.
        animationSpec = if (colors.animScale <= 0f) snap()
            else spring(dampingRatio = 0.62f, stiffness = 420f),
        label = "jellyThumb"
    )
    val track = when {
        checked -> colors.accent
        colors.dark -> Color(0xFF3A4430)
        else -> Color(0xFFD8DECB)
    }
    Box(
        modifier = modifier
            .width(58.dp)
            .height(48.dp)
            .then(
                if (contentDescription != null)
                    Modifier.semantics { this.contentDescription = contentDescription }
                else Modifier
            )
            .toggleable(
                value = checked,
                enabled = enabled && onCheckedChange != null,
                role = Role.Switch,
                onValueChange = { v ->
                    onCheckedChange?.invoke(v)
                    // Callback first: turning Click vibrations ON buzzes
                    // once, turning it OFF stays silent (0.12.6).
                    try { UiKit.vibrate(contextForHaptic) } catch (_: Exception) {}
                }
            )
            .alpha(if (enabled) 1f else 0.45f),
        contentAlignment = Alignment.CenterStart
    ) {
        Box(
            Modifier
                .width(58.dp)
                .height(32.dp)
                .clip(RoundedCornerShape(999.dp))
                .background(track)
        )
        val s = stretch.value
        Box(
            Modifier
                .offset(x = thumbX - if (checked) 0.dp else (9f * s).dp)
                .width((26f + 9f * s).dp)
                .height((26f - 3f * s).dp)
                .shadow(3.dp, RoundedCornerShape(999.dp))
                .clip(RoundedCornerShape(999.dp))
                .background(Color.White)
        )
    }
}
