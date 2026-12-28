package com.rrs.dravion.compose

import android.app.Activity
import android.content.Context
import android.content.ContextWrapper
import android.content.SharedPreferences
import android.graphics.Color as AndroidColor
import android.view.View
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.animateDpAsState
import androidx.compose.animation.core.spring
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Indication
import androidx.compose.foundation.IndicationNodeFactory
import androidx.compose.foundation.LocalIndication
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.selection.toggleable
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
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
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
    if (!Prefs.ui(c).getBoolean("dr_motion_fx", true)) 0
    else when (Prefs.ui(c).getString("dr_shadow_level", "subtle")) {
        "off" -> 0; "strong" -> 10; "glow" -> 16; else -> 6
    }

/** Animation Intensity + Motion effects, read live in Compose (bug 38). */
fun miraAnimScale(c: Context): Float {
    if (!Prefs.ui(c).getBoolean("dr_motion_fx", true)) return 0f
    return when (Prefs.ui(c).getString("dr_animation", "medium")) {
        "low" -> 0.5f; "high" -> 1.6f; else -> 1f
    }
}

fun miraRippleEnabled(c: Context): Boolean =
    Prefs.ui(c).getBoolean("dr_ripple_fx", true)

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
        tint(0, 0.08f); tint(1, 0.14f); tint(2, 0.05f); tint(3, 0.28f)
        tint(8, 0.25f); tint(9, 0.12f); tint(10, 0.14f)
    }
    // Primary follows the readable accent so nothing stays olive (bug 16).
    out[6] = miraAccentReadableInt(accent, dark, out[0])
    out[7] = miraOnColor(out[6])
    return out
}

fun miraCustomOrDynamic(c: Context): Boolean {
    if (Prefs.ui(c).getBoolean("dr_dynamic", false)) return true
    val name = Prefs.ui(c).getString("dr_accent", "lime") ?: "lime"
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
        cardInner = col(2, 0xFFFCFDFA.toInt()),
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
        animationSpec = spring(dampingRatio = 0.62f, stiffness = 420f),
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
                onValueChange = { onCheckedChange?.invoke(it) }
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
