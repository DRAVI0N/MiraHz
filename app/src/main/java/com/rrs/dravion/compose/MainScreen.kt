package com.rrs.dravion.compose

import android.app.Activity
import android.app.usage.UsageStatsManager
import android.content.Context
import android.content.Intent
import android.content.pm.ApplicationInfo
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.drawable.Drawable
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import android.util.LruCache
import android.widget.ImageView
import androidx.activity.compose.BackHandler
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.tween
import androidx.compose.animation.expandVertically
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.shrinkVertically
import androidx.compose.foundation.Canvas as ComposeCanvas
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.Image
import androidx.compose.foundation.LocalOverscrollConfiguration
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.consumeWindowInsets
import androidx.compose.foundation.layout.statusBars
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.ime
import androidx.compose.foundation.layout.navigationBars
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.items as gridItems
import androidx.compose.foundation.lazy.grid.rememberLazyGridState
import androidx.compose.foundation.lazy.items as listItems
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.Text
import androidx.compose.material3.pulltorefresh.PullToRefreshBox
import androidx.compose.material3.pulltorefresh.rememberPullToRefreshState
import androidx.compose.material3.rememberModalBottomSheetState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.draw.scale
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ColorFilter
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.StrokeJoin
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.lerp
import androidx.compose.ui.graphics.drawscope.withTransform
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.platform.LocalLifecycleOwner
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.role
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import com.rrs.dravion.Categories
import com.rrs.dravion.Engine
import com.rrs.dravion.EventLog
import com.rrs.dravion.Prefs
import com.rrs.dravion.R
import com.rrs.dravion.WindowRate
import com.rrs.dravion.ui.UiKit
import java.util.concurrent.Executors
import kotlin.math.PI
import kotlin.math.ceil
import kotlin.math.sin

// ---------------------------------------------------------------------------
// Data + exact MainUi logic (query, filter, sort, rates, icons)
// ---------------------------------------------------------------------------

data class MiraAppEntry(
    val pkg: String,
    val label: String,
    val system: Boolean,
    val sideloaded: Boolean,
    // 0.12.1: always resolved by the shared Categories resolver
    // (manual > known > manifest > guess > Others), never null.
    val category: String,
    val manualCategory: String? = null
)

val MIRA_RATES = listOf(0, 60, 90, 120)

/** 0.12.0: 144/165 options appear only on panels that support them;
 *  a 120Hz phone sees the exact same sheet as before. */
fun miraRates(c: Context): List<Int> {
    val max = com.rrs.dravion.ui.DisplayCheck.panelMaxHz(c)
    return when {
        max >= 165 -> listOf(0, 60, 90, 120, 144, 165)
        max >= 144 -> listOf(0, 60, 90, 120, 144)
        else -> MIRA_RATES
    }
}
val MIRA_CATEGORIES: List<String> = Categories.CATEGORIES

fun miraRateLabel(hz: Int): String = if (hz <= 0) "AUTO" else "${hz}Hz"

// 0.12.1: UI and engine share Prefs rate read/write, so an odd
// restored value (e.g. 75) shows snapped the same everywhere.
fun miraRateForApp(c: Context, pkg: String): Int = Prefs.rateForApp(c, pkg)

fun miraSetRateApp(c: Context, pkg: String, hz: Int) =
    Prefs.setRateApp(c, pkg, hz)

/** Effective rate: per-app value, else its category rate (bug 39 — the
 *  App List tag must show the category rate, not a false AUTO). */
fun miraEffectiveHz(c: Context, app: MiraAppEntry): Int {
    val own = miraRateForApp(c, app.pkg)
    if (own > 0) return own
    return miraRateForCategory(c, app.category)
}

fun miraRateForCategory(c: Context, name: String): Int =
    Prefs.rateForCategory(c, name)

fun miraSetRateCategory(c: Context, name: String, hz: Int) =
    Prefs.setRateCategory(c, name, hz)

fun miraServiceOn(c: Context): Boolean = Prefs.boolSafe(c, "dr_service_on", true)

/** 0.12.1: one dedicated rounded-stroke icon per category (same family,
 *  no duplicates: Social/Maps and Video/Others used to share glyphs). */
fun miraCategoryIconRes(category: String): Int = when (category) {
    "Games" -> R.drawable.dr_ic_cat_games
    "Audio" -> R.drawable.dr_ic_cat_audio
    "Video" -> R.drawable.dr_ic_cat_video
    "Image" -> R.drawable.dr_ic_cat_image
    "Social" -> R.drawable.dr_ic_cat_social
    "News" -> R.drawable.dr_ic_cat_news
    "Maps" -> R.drawable.dr_ic_cat_maps
    "Productivity" -> R.drawable.dr_ic_cat_productivity
    "Accessibility" -> R.drawable.dr_ic_accessibility
    else -> R.drawable.dr_ic_cat_others
}

fun miraGridColumns(c: Context): Int {
    val base = when (
        (Prefs.stringSafe(Prefs.ui(c), "dr_grid_density", "default") ?: "default").lowercase()
    ) {
        "compact" -> 6
        "large" -> 4
        else -> 5
    }
    // 0.12.0 adaptive: foldable/tablet widths get more columns so
    // tiles stay phone-sized; phone widths (<600dp) are unchanged.
    val widthDp = c.resources.configuration.screenWidthDp
    return when {
        widthDp >= 840 -> base + 3
        widthDp >= 600 -> base + 2
        else -> base
    }
}

/** Icon cache: decoded off the main thread, LRU bitmaps, tag-guarded binds. */
object MiraIconCache {
    private val cache = object : LruCache<String, Bitmap>(24 * 1024 * 1024) {
        override fun sizeOf(key: String, value: Bitmap): Int = value.byteCount
    }
    private val pool = Executors.newFixedThreadPool(4)
    private val main = Handler(Looper.getMainLooper())

    fun clear() { cache.evictAll() }

    fun into(iv: ImageView, pkg: String) {
        iv.tag = pkg
        cache.get(pkg)?.let { iv.setImageBitmap(it); return }
        iv.setImageResource(R.drawable.dr_ic_apps)
        val appCtx = iv.context.applicationContext
        pool.execute {
            val bmp = load(appCtx, pkg) ?: return@execute
            cache.put(pkg, bmp)
            main.post { if (iv.tag == pkg) iv.setImageBitmap(bmp) }
        }
    }

    private fun load(c: Context, pkg: String): Bitmap? = try {
        val d: Drawable = c.packageManager.getApplicationIcon(pkg)
        val size = 144
        val bmp = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bmp)
        d.setBounds(0, 0, size, size)
        d.draw(canvas)
        bmp
    } catch (e: Exception) {
        EventLog.log(c, "W", "Icons", "Icon load failed $pkg ${e.javaClass.simpleName}")
        null
    }
}

@Composable
fun MiraAppIcon(pkg: String, sizeDp: Int, modifier: Modifier = Modifier) {
    AndroidView(
        factory = { ctx ->
            ImageView(ctx).apply { scaleType = ImageView.ScaleType.FIT_CENTER }
        },
        update = { MiraIconCache.into(it, pkg) },
        modifier = modifier.size(sizeDp.dp)
    )
}

/** App query + cache, exact MainUi.queryApps. */
object MiraAppData {
    private val pool = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())
    @Volatile private var cached: List<MiraAppEntry>? = null
    @Volatile private var dirty = false

    fun invalidate() { cached = null; dirty = true; MiraIconCache.clear() }

    /** True once after a package install/remove invalidated the list. */
    fun consumeDirty(): Boolean {
        val d = dirty
        dirty = false
        return d
    }

    fun load(c: Context, force: Boolean, cb: (List<MiraAppEntry>) -> Unit) {
        val hit = cached
        if (!force && hit != null) { cb(hit); return }
        val appCtx = c.applicationContext
        pool.execute {
            val apps = query(appCtx).distinctBy { it.pkg }
            cached = apps
            main.post { cb(apps) }
        }
    }

    private fun query(c: Context): List<MiraAppEntry> {
        val pm = c.packageManager
        val launchable = try {
            pm.queryIntentActivities(
                Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER), 0
            ).map { it.activityInfo.packageName }.toSet()
        } catch (_: Exception) { emptySet() }
        val installed = try { pm.getInstalledApplications(0) } catch (_: Exception) { emptyList() }
        val out = ArrayList<MiraAppEntry>()
        for (ai in installed) {
            if (ai.packageName == c.packageName) continue
            val system = (ai.flags and ApplicationInfo.FLAG_SYSTEM) != 0 ||
                (ai.flags and ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) != 0
            if (system && ai.packageName !in launchable) continue
            val label = try { pm.getApplicationLabel(ai).toString() }
            catch (_: Exception) { ai.packageName }
            val installer = try {
                if (android.os.Build.VERSION.SDK_INT >= 30)
                    pm.getInstallSourceInfo(ai.packageName).installingPackageName
                else @Suppress("DEPRECATION") pm.getInstallerPackageName(ai.packageName)
            } catch (_: Exception) { null }
            val sideloaded = !system && installer != "com.android.vending"
            // Shared resolver on the ApplicationInfo already in hand
            // (no second PackageManager query per app).
            out.add(
                MiraAppEntry(
                    ai.packageName, label, system, sideloaded,
                    Categories.forApp(c, ai, label),
                    Categories.manualCategory(c, ai.packageName)
                )
            )
        }
        out.sortBy { it.label.lowercase() }
        EventLog.log(c, "I", "AppList", "Loaded ${out.size} apps")
        return out
    }
}

fun miraExtraFilter(c: Context): Int = Prefs.intSafe(Prefs.ui(c), "dr_app_extra_filter", 0)
fun miraSortFilter(c: Context): Int = Prefs.intSafe(Prefs.ui(c), "dr_app_sort_filter", 0)
fun miraFilterActive(c: Context): Boolean = miraExtraFilter(c) != 0 || miraSortFilter(c) != 0

fun miraApplyFilterSort(
    c: Context, apps: List<MiraAppEntry>, query: String, chip: String
): List<MiraAppEntry> {
    val q = query.trim().lowercase()
    var list = apps.filter { app ->
        when (chip) {
            "system" -> app.system
            "sideloaded" -> app.sideloaded
            else -> true
        }
    }
    if (q.isNotEmpty()) list = list.filter {
        it.label.lowercase().contains(q) || it.pkg.lowercase().contains(q)
    }
    list = when (miraExtraFilter(c)) {
        1 -> list.filter { miraEffectiveHz(c, it) > 0 }
        2 -> list.filter { miraEffectiveHz(c, it) <= 0 }
        60, 90, 120, 144, 165 -> list.filter { miraEffectiveHz(c, it) == miraExtraFilter(c) }
        else -> list
    }
    list = when (miraSortFilter(c)) {
        1 -> list.sortedByDescending { it.label.lowercase() }
        2 -> list.sortedWith(
            compareByDescending<MiraAppEntry> { miraEffectiveHz(c, it) > 0 }
                .thenBy { it.label.lowercase() }
        )
        else -> list.sortedBy { it.label.lowercase() }
    }
    return list
}

fun miraHasUsageAccess(c: Context): Boolean = try {
    val usm = c.getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager
    val now = System.currentTimeMillis()
    !usm.queryUsageStats(UsageStatsManager.INTERVAL_DAILY, now - 86_400_000, now).isNullOrEmpty()
} catch (_: Exception) { false }

fun miraAccessibilityOn(c: Context): Boolean = try {
    Settings.Secure.getString(
        c.contentResolver, Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES
    )?.contains(c.packageName) == true
} catch (_: Exception) { false }

fun miraStartMonitor(c: Context) {
    try {
        c.startForegroundService(
            Intent().setClassName(c, "com.rrs.dravion.services.ForegroundDetectorService")
        )
    } catch (e: Exception) {
        EventLog.log(c, "W", "Engine", "Monitor start failed ${e.javaClass.simpleName} ${e.message}")
    }
}

fun miraStopMonitor(c: Context) {
    try {
        c.stopService(
            Intent().setClassName(c, "com.rrs.dravion.services.ForegroundDetectorService")
        )
    } catch (_: Exception) {
    }
}

/** Per-app rate pick: "applied" pill only after the async write lands;
 *  not foreground / Service off = "saved" wording (0.11.7 truthful pill). */
fun miraPickAppRate(a: Activity, app: MiraAppEntry, hz: Int) {
    miraSetRateApp(a, app.pkg, hz)
    EventLog.log(a, "I", "Rate", "${app.pkg} set to ${miraRateLabel(hz)}")
    val label = if (hz <= 0) "Auto" else "${hz}Hz"
    if (miraServiceOn(a) && Engine.foregroundPkg == app.pkg) {
        Engine.applyForAsync(a.applicationContext, app.pkg, true) { ok, applied ->
            UiKit.pill(a, when {
                ok && applied == hz -> "$label applied"
                ok -> "$label saved · ${if (applied <= 0) "Auto" else "${applied}Hz"} applied by rule"
                else -> "$label saved · apply failed"
            })
        }
    } else {
        UiKit.pill(a, if (miraServiceOn(a)) "$label saved" else "$label saved · Service off")
    }
}

/** Per-category rate pick: same truthful pill via foreground reapply. */
fun miraPickCategoryRate(a: Activity, category: String, hz: Int) {
    miraSetRateCategory(a, category, hz)
    EventLog.log(a, "I", "Rate", "Category $category set to ${miraRateLabel(hz)}")
    val label = if (hz <= 0) "Auto" else "${hz}Hz"
    val fg = Engine.foregroundPkg
    if (miraServiceOn(a) && fg.isNotEmpty()) {
        Engine.applyForAsync(a.applicationContext, fg, true) { ok, applied ->
            UiKit.pill(a, when {
                ok && applied == hz -> "$label applied"
                ok -> "$label saved · foreground stays ${if (applied <= 0) "Auto" else "${applied}Hz"}"
                else -> "$label saved · apply failed"
            })
        }
    } else {
        UiKit.pill(a, if (miraServiceOn(a)) "$label saved" else "$label saved · Service off")
    }
}

/** Manual category move: saved choice wins over known/manifest/guess;
 *  pill says the new category and the rate that now applies. */
fun miraPickAppCategory(a: Activity, app: MiraAppEntry, category: String?) {
    Categories.setManualCategory(a, app.pkg, category)
    MiraAppData.invalidate()
    val effective = category ?: Categories.categoryName(a, app.pkg) ?: "Others"
    EventLog.log(a, "I", "Category",
        "${app.pkg} category set to $effective" +
            if (category == null) " (automatic)" else " (manual)")
    val own = miraRateForApp(a, app.pkg)
    val hz = if (own > 0) own else miraRateForCategory(a, effective)
    val label = if (hz <= 0) "Auto" else "${hz}Hz"
    if (miraServiceOn(a) && Engine.foregroundPkg == app.pkg) {
        Engine.applyForAsync(a.applicationContext, app.pkg, true) { ok, applied ->
            UiKit.pill(a, when {
                ok && applied == hz -> "Category: $effective · $label applied"
                ok -> "Category: $effective · $label saved"
                else -> "Category: $effective · apply failed"
            })
        }
    } else {
        UiKit.pill(a, "Category: $effective · $label" +
            if (miraServiceOn(a)) "" else " · Service off")
    }
}

/** 0.12.1: install/uninstall refresh. PACKAGE_ADDED/REMOVED/REPLACED
 *  are protected system broadcasts (only Android can send them), so
 *  this receiver cannot be spoofed by other apps; on SDK 33+ it is
 *  also registered NOT_EXPORTED. It only invalidates the app cache
 *  and reloads the visible list — no polling, no battery spam. */
@Composable
fun MiraPackageChangeEffect(onChanged: () -> Unit) {
    val context = LocalContext.current
    val current by rememberUpdatedState(onChanged)
    DisposableEffect(context) {
        val receiver = object : android.content.BroadcastReceiver() {
            override fun onReceive(c: Context, intent: Intent) {
                if (intent.data?.schemeSpecificPart == c.packageName) return
                MiraAppData.invalidate()
                current()
            }
        }
        val filter = android.content.IntentFilter().apply {
            addAction(Intent.ACTION_PACKAGE_ADDED)
            addAction(Intent.ACTION_PACKAGE_REMOVED)
            addAction(Intent.ACTION_PACKAGE_REPLACED)
            addDataScheme("package")
        }
        try {
            if (android.os.Build.VERSION.SDK_INT >= 33) {
                context.registerReceiver(
                    receiver, filter, Context.RECEIVER_NOT_EXPORTED)
            } else {
                @Suppress("UnspecifiedRegisterReceiverFlag")
                context.registerReceiver(receiver, filter)
            }
        } catch (e: Exception) {
            EventLog.log(context, "W", "AppList",
                "Package receiver failed ${e.javaClass.simpleName}")
        }
        onDispose {
            try { context.unregisterReceiver(receiver) } catch (_: Exception) {}
        }
    }
}

// ---------------------------------------------------------------------------
// Waveform M, pull-to-refresh pill, rate tag, sheets
// ---------------------------------------------------------------------------

/** Small waveform "M" mark (exact WaveMView points), fully inside its box. */
@Composable
fun MiraWaveM(color: Color, modifier: Modifier = Modifier, progress: Float = 1f) {
    ComposeCanvas(modifier) {
        if (size.width == 0f || size.height == 0f) return@ComposeCanvas
        val stroke = (size.height * 0.13f).coerceAtLeast(2f)
        val pad = stroke
        val w = size.width - pad * 2f
        val top = pad + size.height * 0.08f
        val bottom = size.height - pad - size.height * 0.08f
        val mid = (top + bottom) / 2f
        val pts = listOf(
            0f to bottom, 0.18f to top, 0.38f to mid + (bottom - mid) * 0.35f,
            0.5f to mid, 0.62f to mid + (bottom - mid) * 0.35f, 0.82f to top, 1f to bottom
        )
        val total = pts.size - 1
        val upto = progress.coerceIn(0f, 1f) * total
        val path = Path()
        for (i in pts.indices) {
            val x = pad + pts[i].first * w
            val y = pts[i].second
            if (i == 0) { path.moveTo(x, y); continue }
            if (i <= upto) path.lineTo(x, y) else {
                val f = upto - (i - 1)
                if (f > 0f) {
                    val px = pad + pts[i - 1].first * w
                    path.lineTo(px + (x - px) * f, pts[i - 1].second + (y - pts[i - 1].second) * f)
                }
                break
            }
        }
        drawPath(
            path, color,
            style = Stroke(width = stroke, cap = StrokeCap.Round, join = StrokeJoin.Round)
        )
    }
}

/**
 * Pull-to-refresh wave pill (184x40dp, exact DravionWavePill):
 * follows the finger, wave spins while refreshing, then settles away.
 */
@Composable
fun MiraWavePill(label: String, pull: Float, spinning: Boolean, modifier: Modifier = Modifier) {
    val colors = LocalMiraColors.current
    val transition = rememberInfiniteTransition(label = "wavePill")
    val spinPhase by transition.animateFloat(
        initialValue = 0f, targetValue = (2 * PI).toFloat(),
        animationSpec = infiniteRepeatable(tween(900, easing = LinearEasing), RepeatMode.Restart),
        label = "wavePhase"
    )
    val phase = if (spinning) spinPhase else pull * (2 * PI).toFloat()
    val fraction = pull.coerceIn(0f, 1.4f)
    val scale = if (spinning) 1f else 0.82f + fraction.coerceAtMost(1f) * 0.18f
    val alpha = if (spinning) 1f else (0.35f + fraction * 0.65f).coerceIn(0f, 1f)
    Box(
        modifier
            .size(width = 184.dp, height = 40.dp)
            .offset(y = (fraction * 10f).dp)
            .scale(scale)
            .alpha(alpha)
            .shadow(6.dp, RoundedCornerShape(999.dp))
            .clip(RoundedCornerShape(999.dp))
            .background(colors.dock)
            .semantics { contentDescription = label }
    ) {
        ComposeCanvas(Modifier.fillMaxSize()) {
            val density = this.density
            fun d(v: Float) = v * density
            val cx = d(24f)
            val cy = size.height / 2f
            val amp = d(7f) * (if (spinning) 0.75f + 0.25f * sin(phase)
            else fraction.coerceIn(0.25f, 1f))
            val path = Path()
            val steps = 28
            for (i in 0..steps) {
                val t = i.toFloat() / steps
                val x = cx - d(11f) + t * d(22f)
                val y = cy - amp * sin(t * PI * 2.0 + phase).toFloat() *
                    (0.55f + 0.45f * sin(t * PI).toFloat())
                if (i == 0) path.moveTo(x, y) else path.lineTo(x, y)
            }
            drawPath(
                path, colors.accentReadable,
                style = Stroke(width = d(2.6f), cap = StrokeCap.Round, join = StrokeJoin.Round)
            )
        }
        Text(
            label,
            color = colors.text,
            fontFamily = MiraFont, fontWeight = FontWeight.Bold, fontSize = 13.sp,
            modifier = Modifier
                .align(Alignment.CenterStart)
                .padding(start = 44.dp)
        )
    }
}

/** AUTO / 60Hz / 90Hz / 120Hz tag below the app name (exact rateTagStyle). */
@Composable
fun MiraRateTag(hz: Int, modifier: Modifier = Modifier, compact: Boolean = false) {
    val colors = LocalMiraColors.current
    Box(
        modifier
            .clip(RoundedCornerShape(999.dp))
            .background(if (hz > 0) colors.accent else colors.sage)
            // Compact grid (6 columns): tighter padding + smaller text so
            // "120Hz" never clips inside the tile (bug 40).
            .padding(horizontal = if (compact) 5.dp else 9.dp, vertical = 3.dp),
        contentAlignment = Alignment.Center
    ) {
        Text(
            miraRateLabel(hz),
            color = if (hz > 0) colors.onAccent else colors.muted,
            fontFamily = MiraFont, fontWeight = FontWeight.Bold,
            fontSize = if (compact) 10.sp else 11.sp,
            maxLines = 1, softWrap = false
        )
    }
}

sealed interface MiraSheet {
    data class AppRate(val app: MiraAppEntry) : MiraSheet
    data class AppOptions(val app: MiraAppEntry) : MiraSheet
    data class AppCategory(val app: MiraAppEntry) : MiraSheet
    data class CategoryRate(val category: String) : MiraSheet
    data object Filter : MiraSheet
}

/** Shared sheet shell: dr_rate_sheet (28dp top corners, handle, title, Cancel). */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun MiraSheetShell(
    title: String,
    message: String?,
    onDismiss: () -> Unit,
    content: @Composable () -> Unit
) {
    val colors = LocalMiraColors.current
    val context = LocalContext.current
    ModalBottomSheet(
        // Scrim tap / swipe dismiss buzzes like every other tap (0.12.6).
        onDismissRequest = {
            try { UiKit.vibrate(context) } catch (_: Exception) {}
            onDismiss()
        },
        sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true),
        containerColor = colors.sheet,
        contentColor = colors.text,
        shape = RoundedCornerShape(topStart = 28.dp, topEnd = 28.dp),
        dragHandle = {
            Box(
                Modifier
                    .padding(top = 10.dp, bottom = 14.dp)
                    .size(width = 40.dp, height = 4.dp)
                    .clip(RoundedCornerShape(999.dp))
                    .background(colors.outline)
            )
        }
    ) {
        // 0.12.14 (Chowkidar R1): this sheet is its own dialog
        // window and votes like the activity, or opening it in
        // a MiraHz popup over a game dips the panel to 60.
        val sheetView = androidx.compose.ui.platform.LocalView.current
        LaunchedEffect(sheetView) {
            while (true) {
                try {
                    val provider = sheetView.parent as?
                        androidx.compose.ui.window.DialogWindowProvider
                    if (provider != null) {
                        WindowRate.applyToWindow(context, provider.window)
                    }
                } catch (_: Exception) {}
                kotlinx.coroutines.delay(700L)
            }
        }
        Text(
            title, color = colors.text, fontFamily = MiraFont,
            fontWeight = FontWeight.Bold, fontSize = 20.sp,
            modifier = Modifier.padding(horizontal = 20.dp).padding(bottom = 4.dp)
        )
        if (!message.isNullOrBlank()) {
            Text(
                message, color = colors.muted, fontFamily = MiraFont, fontSize = 16.sp,
                modifier = Modifier.padding(horizontal = 20.dp).padding(bottom = 4.dp)
            )
        }
        // Scrollable body with Cancel pinned below it: on small screens
        // or large fonts the Filter sheet's Done/Reset row scrolls into
        // reach instead of clipping off the bottom (bug 35).
        Column(
            Modifier
                .fillMaxWidth()
                .heightIn(max = 520.dp)
                .verticalScroll(rememberScrollState())
                .padding(horizontal = 20.dp, vertical = 10.dp)
        ) { content() }
        Box(
            Modifier
                .fillMaxWidth()
                .heightIn(min = 48.dp)
                .clip(RoundedCornerShape(999.dp))
                .miraClickable(role = Role.Button) { onDismiss() }
                .padding(horizontal = 20.dp, vertical = 12.dp)
                .navigationBarsPadding(),
            contentAlignment = Alignment.CenterEnd
        ) {
            Text(
                stringResource(R.string.dr_cancel), color = colors.muted,
                fontFamily = MiraFont, fontSize = 16.sp
            )
        }
    }
}

/** One dr_rate_option_row: 56dp, cardInner, check on the selected row. */
@Composable
fun MiraOptionRow(label: String, selected: Boolean, onClick: () -> Unit) {
    val colors = LocalMiraColors.current
    Row(
        Modifier
            .fillMaxWidth()
            .padding(bottom = 10.dp)
            .height(56.dp)
            .clip(RoundedCornerShape(20.dp))
            .background(
                if (selected) colors.accent.copy(alpha = if (colors.dark) 46f / 255f else 56f / 255f)
                else colors.cardInner
            )
            .then(
                if (selected) Modifier.border(
                    1.dp, colors.accent.copy(alpha = 150f / 255f), RoundedCornerShape(20.dp)
                ) else Modifier
            )
            .semantics { this.selected = selected; role = Role.RadioButton }
            .miraClickable(role = Role.Button, onClick = onClick)
            .padding(horizontal = 16.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Text(
            label, color = colors.text, fontFamily = MiraFont, fontSize = 16.sp,
            fontWeight = if (selected) FontWeight.Bold else FontWeight.Normal,
            modifier = Modifier.weight(1f)
        )
        Text(
            if (selected) "✓" else "", color = colors.accentReadable,
            fontFamily = MiraFont, fontSize = 20.sp, textAlign = TextAlign.Center,
            modifier = Modifier.width(40.dp)
        )
    }
}

/** Rate sheet Auto / 60 / 90 / 120 (shared by app and category). */
@Composable
fun MiraRateSheet(
    title: String,
    currentHz: Int,
    message: String?,
    onDismiss: () -> Unit,
    onPick: (Int) -> Unit
) {
    val context = LocalContext.current
    MiraSheetShell(title, message, onDismiss) {
        for (hz in miraRates(context)) {
            MiraOptionRow(
                label = if (hz == 0) "Auto" else "${hz}Hz",
                selected = hz == currentHz
            ) {
                onDismiss()
                onPick(hz)
            }
        }
    }
}

/** Filter sheet: Show + Sort sections, Reset / Done (exact showFilterSheet). */
@Composable
fun MiraFilterSheet(onDismiss: () -> Unit, onChanged: () -> Unit) {
    val colors = LocalMiraColors.current
    val context = LocalContext.current
    var tick by remember { mutableIntStateOf(0) }
    val extra = remember(tick) { miraExtraFilter(context) }
    val sort = remember(tick) { miraSortFilter(context) }
    MiraSheetShell("Filter apps", "Show and sort the App List.", onDismiss) {
        @Composable
        fun Section(title: String) {
            Text(
                title, color = colors.muted, fontFamily = MiraFont,
                fontWeight = FontWeight.Bold, fontSize = 12.sp,
                modifier = Modifier.padding(start = 4.dp, top = 10.dp, bottom = 8.dp)
            )
        }
        Section("Show")
        val shows = listOf(
            0 to "Show All", 1 to "Configured", 2 to "Auto"
        ) + miraRates(context).filter { it > 0 }.map { it to "${it}Hz" }
        for ((value, label) in shows) {
            MiraOptionRow(label, extra == value) {
                Prefs.ui(context).edit().putInt("dr_app_extra_filter", value).apply()
                UiKit.pill(context, "Filter: $label")
                onChanged(); tick++
            }
        }
        Section("Sort")
        val sorts = listOf(0 to "A-Z", 1 to "Z-A", 2 to "Configured first")
        for ((value, label) in sorts) {
            MiraOptionRow(label, sort == value) {
                Prefs.ui(context).edit().putInt("dr_app_sort_filter", value).apply()
                UiKit.pill(context, "Sort: $label")
                onChanged(); tick++
            }
        }
        Row(Modifier.fillMaxWidth().padding(top = 14.dp, bottom = 4.dp)) {
            Box(
                Modifier
                    .weight(1f)
                    .height(52.dp)
                    .clip(RoundedCornerShape(999.dp))
                    .background(colors.cardInner)
                    .miraClickable(role = Role.Button) {
                        Prefs.ui(context).edit().putInt("dr_app_extra_filter", 0)
                            .putInt("dr_app_sort_filter", 0).apply()
                        UiKit.pill(context, "Filter reset")
                        onChanged(); tick++
                    },
                contentAlignment = Alignment.Center
            ) {
                Text(
                    "Reset", color = colors.muted, fontFamily = MiraFont,
                    fontWeight = FontWeight.Bold, fontSize = 16.sp
                )
            }
            Spacer(Modifier.width(10.dp))
            Box(
                Modifier
                    .weight(1f)
                    .height(52.dp)
                    .clip(RoundedCornerShape(999.dp))
                    .background(colors.accent)
                    .miraClickable(role = Role.Button) { onDismiss() },
                contentAlignment = Alignment.Center
            ) {
                Text(
                    "Done", color = colors.onAccent, fontFamily = MiraFont,
                    fontWeight = FontWeight.Bold, fontSize = 16.sp
                )
            }
        }
    }
}

/** Sheet dispatcher used by MainScreen and CategoryDetailScreen. */
@Composable
fun MiraSheetHost(
    sheet: MiraSheet?,
    onDismiss: () -> Unit,
    onChanged: () -> Unit,
    onAppsChanged: () -> Unit = onChanged,
    onOpenSheet: (MiraSheet) -> Unit = {}
) {
    val context = LocalContext.current
    val activity = context as? Activity ?: return
    when (sheet) {
        is MiraSheet.AppRate -> {
            val app = sheet.app
            val current = miraRateForApp(context, app.pkg)
            val cat = app.category
            val catHz = miraRateForCategory(context, cat)
            val message = buildString {
                append(app.pkg)
                append("\nCategory: $cat (${miraRateLabel(catHz)})")
                if (app.manualCategory != null) append(" · set by you")
                if (current > 0 && catHz > 0 && current != catHz)
                    append("\nThis app overrides the category rate.")
            }
            MiraRateSheet(app.label, current, message, onDismiss) { hz ->
                miraPickAppRate(activity, app, hz)
                onChanged()
            }
        }
        is MiraSheet.AppOptions -> {
            val app = sheet.app
            MiraSheetShell(
                app.label,
                "Category: ${app.category}" +
                    if (app.manualCategory != null) " · set by you" else "",
                onDismiss
            ) {
                MiraOptionRow("Change category", false) {
                    onOpenSheet(MiraSheet.AppCategory(app))
                }
                MiraOptionRow("App info", false) {
                    onDismiss()
                    miraOpenAppInfo(activity, app)
                }
            }
        }
        is MiraSheet.AppCategory -> {
            val app = sheet.app
            MiraSheetShell(
                "Category for ${app.label}",
                "Your choice wins over the detected category and is " +
                    "saved in backups.",
                onDismiss
            ) {
                MiraOptionRow(
                    "Automatic (detected)", app.manualCategory == null
                ) {
                    onDismiss()
                    miraPickAppCategory(activity, app, null)
                    onAppsChanged()
                }
                for (category in MIRA_CATEGORIES) {
                    MiraOptionRow(category, app.manualCategory == category) {
                        onDismiss()
                        miraPickAppCategory(activity, app, category)
                        onAppsChanged()
                    }
                }
            }
        }
        is MiraSheet.CategoryRate -> {
            MiraRateSheet(
                sheet.category,
                miraRateForCategory(context, sheet.category),
                "Applies to every ${sheet.category} app without its own rate.",
                onDismiss
            ) { hz ->
                miraPickCategoryRate(activity, sheet.category, hz)
                onChanged()
            }
        }
        MiraSheet.Filter -> MiraFilterSheet(onDismiss, onChanged)
        null -> Unit
    }
}

// ---------------------------------------------------------------------------
// Header, dock, pages
// ---------------------------------------------------------------------------

@Composable
private fun MiraIconCircle(
    iconRes: Int,
    description: String,
    onClick: () -> Unit,
    modifier: Modifier = Modifier
) {
    val colors = LocalMiraColors.current
    Box(
        modifier
            .size(48.dp)
            .shadow(colors.glowDp.dp, CircleShape,
                ambientColor = colors.accentReadable,
                spotColor = colors.accentReadable)
            .clip(CircleShape)
            .background(colors.card)
            .border(1.dp, colors.outline.copy(alpha = 0.55f), CircleShape)
            .miraClickable(role = Role.Button, onClick = onClick)
            .semantics { contentDescription = description },
        contentAlignment = Alignment.Center
    ) {
        Icon(
            painterResource(iconRes), contentDescription = null,
            tint = colors.accentReadable, modifier = Modifier.size(24.dp)
        )
    }
}

@Composable
private fun MiraChip(label: String, selected: Boolean, modifier: Modifier, onClick: () -> Unit) {
    val colors = LocalMiraColors.current
    Box(
        modifier
            .heightIn(min = 48.dp)
            .clip(RoundedCornerShape(999.dp))
            .background(if (selected) colors.accent else colors.card)
            .semantics { this.selected = selected; role = Role.Tab }
            .miraClickable(role = Role.Button, onClick = onClick)
            .padding(horizontal = 6.dp),
        contentAlignment = Alignment.Center
    ) {
        Text(
            label.uppercase(),
            color = if (selected) colors.onAccent else colors.muted,
            fontFamily = MiraMonoFont, fontSize = 11.sp,
            fontWeight = if (selected) FontWeight.Bold else FontWeight.Normal,
            letterSpacing = 0.88.sp, maxLines = 1
        )
    }
}

/** Service card: two-line text (Service / Detection · Writing · Hz) + jelly switch. */
@Composable
private fun MiraServiceCard(refreshTick: Int, onToggled: () -> Unit) {
    val colors = LocalMiraColors.current
    val context = LocalContext.current
    var hzTick by remember { mutableIntStateOf(0) }
    // Battery audit (Chowkidar BUG-2): tick only while RESUMED.
    // Composition alone survives backgrounding (process kept alive
    // by the monitor/Accessibility), so an unguarded loop woke
    // every 1.5s forever with the app in the background.
    val lifecycleOwner = LocalLifecycleOwner.current
    var resumed by remember {
        mutableStateOf(lifecycleOwner.lifecycle.currentState
            .isAtLeast(Lifecycle.State.RESUMED))
    }
    DisposableEffect(lifecycleOwner) {
        val observer = LifecycleEventObserver { _, event ->
            when (event) {
                Lifecycle.Event.ON_RESUME -> resumed = true
                Lifecycle.Event.ON_PAUSE -> resumed = false
                else -> { }
            }
        }
        lifecycleOwner.lifecycle.addObserver(observer)
        onDispose { lifecycleOwner.lifecycle.removeObserver(observer) }
    }
    val screenUpdates = Prefs.battOn(context, Prefs.BATT_SCREEN_UPDATES)
    LaunchedEffect(resumed, screenUpdates) {
        while (resumed && screenUpdates) {
            kotlinx.coroutines.delay(1500)
            hzTick++
        }
    }
    val serviceOn = remember(refreshTick, hzTick) { miraServiceOn(context) }
    val detection = remember(refreshTick, hzTick) {
        when (Prefs.stringSafe(Prefs.ui(context), "dr_active_engine", "accessibility")) {
            "usage" -> "Usage Access"
            else -> "Accessibility"
        }
    }
    val writing = remember(refreshTick, hzTick) {
        when (Prefs.stringSafe(Prefs.ui(context), "dr_writer_engine", "modify")) {
            "wireless" -> "Wireless debugging"
            "shizuku" -> "Shizuku"
            else -> "Modify system settings"
        }
    }
    val hz = remember(refreshTick, hzTick) { Engine.currentHz }
    val hzText = if (!serviceOn) "Auto (service off)" else if (hz <= 0) "Auto" else "${hz}Hz"

    fun toggle(on: Boolean) {
        Prefs.ui(context).edit().putBoolean("dr_service_on", on).apply()
        if (on) {
            miraStartMonitor(context)
            Thread { Engine.refresh(context.applicationContext) }.start()
            UiKit.pill(context, "Service on")
            EventLog.log(context, "I", "Service", "Service ON from App List")
        } else {
            miraStopMonitor(context)
            Engine.serviceOff(context.applicationContext) { ok, _ ->
                UiKit.pill(context, if (ok) "Service off — Auto applied"
                    else "Service off — Auto apply failed")
            }
            EventLog.log(context, "I", "Service", "Service OFF from App List")
        }
        hzTick++
        onToggled()
    }

    Row(
        Modifier
            .fillMaxWidth()
            .padding(top = 8.dp)
            .heightIn(min = 56.dp)
            .shadow(colors.glowDp.dp, RoundedCornerShape(24.dp), ambientColor = colors.accentReadable, spotColor = colors.accentReadable)
            .clip(RoundedCornerShape(24.dp))
            .background(colors.card)
            .miraClickable(role = Role.Button) { toggle(!serviceOn) }
            .padding(horizontal = 14.dp, vertical = 6.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(
            Modifier.size(36.dp).clip(CircleShape).background(colors.sage),
            contentAlignment = Alignment.Center
        ) {
            Icon(
                painterResource(R.drawable.dr_ic_bolt), contentDescription = null,
                tint = colors.accentReadable, modifier = Modifier.size(20.dp)
            )
        }
        Column(
            Modifier
                .weight(1f)
                .padding(start = 12.dp, end = 8.dp)
        ) {
            Text(
                "Service", color = colors.text, fontFamily = MiraFont,
                fontWeight = FontWeight.Bold, fontSize = 13.sp, maxLines = 1
            )
            Text(
                "$detection · $writing · $hzText",
                color = colors.muted, fontFamily = MiraFont, fontSize = 12.5.sp,
                maxLines = 2
            )
        }
        MiraJellySwitch(
            checked = serviceOn,
            onCheckedChange = { toggle(it) },
            contentDescription = "Service"
        )
    }
}

/**
 * Floating-header height estimate for the first frame, before
 * onSizeChanged lands (0.12.12). Title is 32sp MiraSoft
 * (line ratio 1.276 = 40.83dp at fontScale 1), so the estimate
 * scales with density.fontScale - a fixed-dp estimate jumped
 * ~12dp on first visit at fontScale 1.3. Non-App-List pill:
 * status + 6 + 10 + (title + 18 subtitle) + 16. App List adds
 * search 66 + chips 56 + service card 8 + max(60 switch row,
 * 12 + 48.49*fontScale two-line text). Ceiled, and callers
 * floor padding at the estimate so it never shrinks when the
 * measurement (or subtitle animation) lands.
 */
private fun miraHeaderEstimateDp(statusTop: Dp, fontScale: Float,
                                 appList: Boolean): Dp {
    val title = 40.83f * fontScale
    val fixed = if (appList)
        180f + maxOf(60f, 12f + 48.49f * fontScale)
    else 50f
    return statusTop + ceil(fixed + title).dp
}

@Composable
private fun MiraDock(tab: Int, onTab: (Int) -> Unit) {
    val colors = LocalMiraColors.current
    val items = listOf(
        Triple(R.drawable.dr_ic_list, stringResource(R.string.dr_app_list), 0),
        Triple(R.drawable.dr_ic_apps, stringResource(R.string.tab_categories_test), 1),
        Triple(R.drawable.dr_ic_settings, stringResource(R.string.dr_settings_title), 2)
    )
    val selectedTab = if (tab == 3) 2 else tab
    // Reference dock (old build, user screenshot): NO selected pill inside
    // the dock. A small solid accent dash sits centred over the selected
    // tab just above the dock top edge, and a soft tilted elliptical
    // accent glow is centred on the selected icon, spilling outside the
    // dock and fading out. Dash + glow slide together between tabs.
    // Shadow-intensity scales the glow; Off hides the glow, dash stays.
    val rtl = LocalLayoutDirection.current == LayoutDirection.Rtl
    val centreFraction by animateFloatAsState(
        targetValue = if (rtl) 1f - (selectedTab + 0.5f) / 3f
            else (selectedTab + 0.5f) / 3f,
        animationSpec = tween(
            if (colors.animScale > 0f) (240 * colors.animScale).toInt().coerceAtLeast(1) else 0
        ),
        label = "dockCentre"
    )
    // Near-white/near-black accents: raw accent glow/dash would vanish on
    // the dock, so fall back to the readable accent (contrast guard).
    val accentLum = 0.299f * colors.accent.red + 0.587f * colors.accent.green +
        0.114f * colors.accent.blue
    val extremeAccent = accentLum > 0.85f || accentLum < 0.05f
    val glowColor = if (extremeAccent) colors.accentReadable else colors.accent
    // 0.11.7: selected icon/label use accentReadable (contrast-safe in
    // Light too); glow colour itself stays the raw accent.
    val selectedColor = colors.accentReadable
    val glowAlpha = when (colors.glowDp) {
        0 -> 0f
        10 -> 0.44f
        16 -> 0.54f
        else -> 0.34f
    } + if (colors.dark && colors.glowDp > 0) 0.08f else 0f
    BoxWithConstraints(
        Modifier
            .fillMaxWidth()
            .navigationBarsPadding()
            .padding(horizontal = 20.dp)
            .padding(bottom = 16.dp)
            .height(104.dp)
    ) {
        val centreX = maxWidth * centreFraction
        // Dock surface (72dp at the bottom; 32dp above it holds dash+glow spill).
        Box(
            Modifier
                .align(Alignment.BottomCenter)
                .fillMaxWidth()
                .height(72.dp)
                .shadow(
                    (if (colors.glowDp == 0) 2 else 5).dp,
                    RoundedCornerShape(34.dp), clip = false,
                    ambientColor = colors.text.copy(alpha = if (colors.dark) 0.30f else 0.10f),
                    spotColor = colors.text.copy(alpha = if (colors.dark) 0.30f else 0.10f)
                )
                .clip(RoundedCornerShape(36.dp))
                .background(colors.dock)
                .miraBlockTouches()
        )
        // Tilted elliptical glow over the dock surface, under the tabs,
        // unclipped so it spills outside the dock like the reference.
        if (glowAlpha > 0f) {
            Box(
                Modifier
                    .fillMaxSize()
                    .drawBehind {
                        // 0.11.7: bigger spill like the reference: glow
                        // reaches ~22dp above the dock top edge and a
                        // little below the dock, fading radial only.
                        val centre = Offset(centreX.toPx(), 62.dp.toPx())
                        val radiusX = 88.dp.toPx()
                        withTransform({
                            rotate(-8f, centre)
                            scale(1f, 0.60f, centre)
                        }) {
                            drawCircle(
                                brush = Brush.radialGradient(
                                    colorStops = arrayOf(
                                        0f to glowColor.copy(alpha = glowAlpha),
                                        0.55f to glowColor.copy(alpha = glowAlpha * 0.45f),
                                        1f to Color.Transparent
                                    ),
                                    center = centre, radius = radiusX
                                ),
                                radius = radiusX, center = centre
                            )
                        }
                    }
            )
        }
        Row(
            Modifier
                .align(Alignment.BottomCenter)
                .fillMaxWidth()
                .height(72.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            for ((iconRes, label, index) in items) {
                val selected = index == selectedTab
                val pulse = remember { Animatable(1f) }
                LaunchedEffect(selected) {
                    if (selected && colors.animScale > 0f) {
                        val d = (160 * colors.animScale).toInt().coerceAtLeast(1)
                        pulse.animateTo(1.04f, tween(d))
                        pulse.animateTo(1f, tween(d))
                    }
                }
                Column(
                    Modifier
                        .weight(1f)
                        .fillMaxHeight()
                        .scale(pulse.value)
                        .clip(RoundedCornerShape(999.dp))
                        .miraClickable(
                            interactionSource = remember { MutableInteractionSource() },
                            indication = null, useDefaultIndication = false, role = Role.Tab
                        ) { onTab(index) }
                        .semantics {
                            contentDescription = label
                            this.selected = selected
                        },
                    horizontalAlignment = Alignment.CenterHorizontally,
                    verticalArrangement = Arrangement.Center
                ) {
                    Icon(
                        painterResource(iconRes), contentDescription = null,
                        tint = if (selected) selectedColor else colors.muted,
                        modifier = Modifier.size(24.dp).alpha(if (selected) 1f else 0.75f)
                    )
                    Text(
                        label,
                        color = if (selected) selectedColor else colors.muted,
                        fontFamily = MiraFont, fontSize = 10.sp,
                        fontWeight = if (selected) FontWeight.Bold else FontWeight.Normal,
                        modifier = Modifier.padding(top = 2.dp), maxLines = 1
                    )
                }
            }
        }
        // Top dash indicator, centred exactly over the selected tab.
        Box(
            Modifier
                .offset(x = centreX - 13.dp, y = 22.dp)
                .size(width = 26.dp, height = 5.dp)
                .clip(RoundedCornerShape(999.dp))
                .background(selectedColor)
                .semantics { contentDescription = "MiraDockDash" }
        )
    }
}

@OptIn(ExperimentalFoundationApi::class)
@Composable
private fun MiraAppTile(
    app: MiraAppEntry, hz: Int, compact: Boolean = false,
    onClick: () -> Unit, onLongClick: () -> Unit
) {
    val colors = LocalMiraColors.current
    Column(
        Modifier
            .fillMaxWidth()
            .heightIn(min = 94.dp)
            .clip(RoundedCornerShape(16.dp))
            .background(colors.card)
            .miraCombinedClickable(
                role = Role.Button, onClick = onClick, onLongClick = onLongClick
            )
            .padding(horizontal = if (compact) 3.dp else 7.dp, vertical = 8.dp)
            .semantics { contentDescription = "${app.label}, ${miraRateLabel(hz)}" },
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        MiraAppIcon(app.pkg, 48)
        Text(
            app.label, color = colors.text, fontFamily = MiraFont, fontSize = 11.5.sp,
            textAlign = TextAlign.Center, maxLines = 2, overflow = TextOverflow.Ellipsis,
            modifier = Modifier.fillMaxWidth().padding(top = 6.dp)
        )
        MiraRateTag(hz, Modifier.padding(top = 5.dp), compact = compact)
    }
}

@OptIn(ExperimentalFoundationApi::class)
@Composable
private fun MiraAppRow(
    app: MiraAppEntry,
    hz: Int,
    effectiveHz: Int,
    overridden: Boolean,
    onClick: () -> Unit,
    onLongClick: () -> Unit
) {
    val colors = LocalMiraColors.current
    Row(
        Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(24.dp))
            .background(colors.card)
            .miraCombinedClickable(
                role = Role.Button, onClick = onClick, onLongClick = onLongClick
            )
            .padding(horizontal = 20.dp, vertical = 12.dp)
            .semantics { contentDescription = "${app.label}, ${miraRateLabel(effectiveHz)}" },
        verticalAlignment = Alignment.CenterVertically
    ) {
        MiraAppIcon(app.pkg, 46, Modifier.padding(start = 2.dp, end = 12.dp))
        Column(Modifier.weight(1f)) {
            Text(
                app.label, color = colors.text, fontFamily = MiraFont, fontSize = 15.sp,
                maxLines = 1, overflow = TextOverflow.Ellipsis
            )
            if (overridden) {
                Text(
                    stringResource(R.string.dr_overridden), color = colors.muted,
                    fontFamily = MiraFont, fontSize = 10.sp,
                    modifier = Modifier.padding(top = 2.dp)
                )
            }
        }
        Spacer(Modifier.width(8.dp))
        MiraRateTag(effectiveHz)
    }
}

private fun miraOpenAppInfo(a: Activity, app: MiraAppEntry) {
    try {
        a.startActivity(
            Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                .setData(Uri.parse("package:${app.pkg}"))
        )
        UiKit.pill(a, "App info: ${app.label}")
    } catch (e: Exception) {
        EventLog.log(a, "W", "AppList", "App info failed ${app.pkg} ${e.message}")
        UiKit.pill(a, "Could not open app info")
    }
}

@OptIn(ExperimentalMaterial3Api::class, ExperimentalFoundationApi::class)
@Composable
private fun MiraAppListPage(
    activity: Activity,
    apps: List<MiraAppEntry>,
    loading: Boolean,
    refreshing: Boolean,
    query: String,
    chip: String,
    listMode: Boolean,
    ratesTick: Int,
    onRefresh: () -> Unit,
    onSheet: (MiraSheet) -> Unit,
    onScrollCollapse: (Boolean) -> Unit,
    topContentPadding: Dp = 10.dp,
    bottomContentPadding: Dp = 132.dp
) {
    val colors = LocalMiraColors.current
    val context = LocalContext.current
    val shown = remember(apps, query, chip, ratesTick) {
        miraApplyFilterSort(context, apps, query, chip)
    }
    val gridState = rememberLazyGridState()
    val listState = rememberLazyListState()
    val density = LocalDensity.current
    LaunchedEffect(gridState.firstVisibleItemIndex, gridState.firstVisibleItemScrollOffset, listMode) {
        if (!listMode) {
            val offsetPx = if (gridState.firstVisibleItemIndex > 0) Int.MAX_VALUE
            else gridState.firstVisibleItemScrollOffset
            onScrollCollapse(offsetPx > with(density) { 120.dp.roundToPx() })
        }
    }
    LaunchedEffect(listState.firstVisibleItemIndex, listState.firstVisibleItemScrollOffset, listMode) {
        if (listMode) {
            val offsetPx = if (listState.firstVisibleItemIndex > 0) Int.MAX_VALUE
            else listState.firstVisibleItemScrollOffset
            onScrollCollapse(offsetPx > with(density) { 120.dp.roundToPx() })
        }
    }
    val pullState = rememberPullToRefreshState()
    CompositionLocalProvider(LocalOverscrollConfiguration provides null) {
        PullToRefreshBox(
            isRefreshing = refreshing,
            onRefresh = onRefresh,
            state = pullState,
            modifier = Modifier.fillMaxSize(),
            indicator = {
                if (refreshing || pullState.distanceFraction > 0f) {
                    MiraWavePill(
                        label = "Refreshing apps",
                        pull = pullState.distanceFraction,
                        spinning = refreshing,
                        modifier = Modifier
                            .align(Alignment.TopCenter)
                            .padding(top = topContentPadding)
                    )
                }
            }
        ) {
            when {
                loading && apps.isEmpty() -> Box(
                    Modifier.fillMaxSize(), contentAlignment = Alignment.Center
                ) {
                    CircularProgressIndicator(
                        color = colors.accentReadable,
                        modifier = Modifier.size(48.dp)
                            .semantics {
                                contentDescription = context.getString(R.string.dr_loading_apps)
                            }
                    )
                }
                shown.isEmpty() && apps.isNotEmpty() -> Box(
                    Modifier.fillMaxSize(), contentAlignment = Alignment.Center
                ) {
                    Text(
                        stringResource(R.string.dr_no_apps), color = colors.muted,
                        fontFamily = MiraFont, fontSize = 15.sp, textAlign = TextAlign.Center,
                        modifier = Modifier.padding(32.dp)
                    )
                }
                listMode -> LazyColumn(
                    state = listState,
                    modifier = Modifier.fillMaxSize(),
                    contentPadding = PaddingValues(
                        start = 16.dp, end = 16.dp, top = topContentPadding, bottom = bottomContentPadding
                    ),
                    verticalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    listItems(shown, key = { it.pkg }) { app ->
                        val hz = miraRateForApp(context, app.pkg)
                        val catHz = miraRateForCategory(context, app.category)
                        MiraAppRow(
                            app, hz, miraEffectiveHz(context, app),
                            overridden = hz > 0 && catHz > 0 && hz != catHz,
                            onClick = {
                                onSheet(MiraSheet.AppRate(app))
                            },
                            onLongClick = { onSheet(MiraSheet.AppOptions(app)) }
                        )
                    }
                }
                else -> LazyVerticalGrid(
                    columns = GridCells.Fixed(miraGridColumns(context)),
                    state = gridState,
                    modifier = Modifier.fillMaxSize(),
                    contentPadding = PaddingValues(
                        start = 14.dp, end = 14.dp, top = topContentPadding, bottom = bottomContentPadding
                    ),
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                    verticalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    gridItems(shown, key = { it.pkg }) { app ->
                        MiraAppTile(
                            app, miraEffectiveHz(context, app),
                            compact = miraGridColumns(context) >= 6,
                            onClick = {
                                onSheet(MiraSheet.AppRate(app))
                            },
                            onLongClick = { onSheet(MiraSheet.AppOptions(app)) }
                        )
                    }
                }
            }
        }
    }
}

@OptIn(ExperimentalMaterial3Api::class, ExperimentalFoundationApi::class)
@Composable
private fun MiraCategoriesPage(
    activity: Activity,
    apps: List<MiraAppEntry>,
    refreshing: Boolean,
    ratesTick: Int,
    onRefresh: () -> Unit,
    onSheet: (MiraSheet) -> Unit,
    topContentPadding: Dp = 12.dp,
    bottomContentPadding: Dp = 132.dp
) {
    val colors = LocalMiraColors.current
    val context = LocalContext.current
    val counts = remember(apps) {
        apps.groupingBy { it.category }.eachCount()
    }
    val pullState = rememberPullToRefreshState()
    CompositionLocalProvider(LocalOverscrollConfiguration provides null) {
        PullToRefreshBox(
            isRefreshing = refreshing,
            onRefresh = onRefresh,
            state = pullState,
            modifier = Modifier.fillMaxSize(),
            indicator = {
                if (refreshing || pullState.distanceFraction > 0f) {
                    MiraWavePill(
                        label = "Refreshing apps",
                        pull = pullState.distanceFraction,
                        spinning = refreshing,
                        modifier = Modifier
                            .align(Alignment.TopCenter)
                            .padding(top = topContentPadding)
                    )
                }
            }
        ) {
            LazyVerticalGrid(
                columns = GridCells.Fixed(2),
                modifier = Modifier.fillMaxSize(),
                contentPadding = PaddingValues(
                    start = 16.dp, end = 16.dp, top = topContentPadding, bottom = bottomContentPadding
                ),
                horizontalArrangement = Arrangement.spacedBy(14.dp),
                verticalArrangement = Arrangement.spacedBy(14.dp)
            ) {
                gridItems(MIRA_CATEGORIES, key = { it }) { category ->
                    val count = counts[category] ?: 0
                    val hz = remember(ratesTick, category) {
                        miraRateForCategory(context, category)
                    }
                    Column(
                        Modifier
                            .fillMaxWidth()
                            .shadow(colors.glowDp.dp, RoundedCornerShape(24.dp),
                                ambientColor = colors.accentReadable, spotColor = colors.accentReadable)
                            .clip(RoundedCornerShape(24.dp))
                            .background(colors.card)
                            .miraCombinedClickable(
                                role = Role.Button,
                                onClick = {
                                    activity.startActivity(
                                        Intent().setClassName(
                                            activity,
                                            "com.rrs.dravion.views.CategoryDetailActivity"
                                        ).putExtra("category", category)
                                            .putExtra("category_name", category)
                                    )
                                },
                                onLongClick = {
                                    onSheet(MiraSheet.CategoryRate(category))
                                }
                            )
                            .semantics {
                                contentDescription = "$category category, " +
                                    "$count apps, refresh rate " +
                                    miraRateLabel(hz) +
                                    ". Long-press to change the rate."
                            }
                    ) {
                        Column(
                            Modifier
                                .fillMaxWidth()
                                .height(112.dp)
                                .padding(horizontal = 10.dp),
                            horizontalAlignment = Alignment.CenterHorizontally,
                            verticalArrangement = Arrangement.Center
                        ) {
                            // Pale accent circle (Settings icon-tile style):
                            // accent alpha reads in Light/Dark/AMOLED and
                            // follows custom/Dynamic accent like the glyph.
                            Box(
                                Modifier.size(62.dp).clip(CircleShape)
                                    .background(colors.accentReadable.copy(alpha = 0.13f)),
                                contentAlignment = Alignment.Center
                            ) {
                                Icon(
                                    painterResource(miraCategoryIconRes(category)),
                                    contentDescription = null,
                                    tint = colors.accentReadable,
                                    modifier = Modifier.size(36.dp)
                                )
                            }
                            Text(
                                "$category · $count",
                                color = colors.text, fontFamily = MiraFont,
                                fontWeight = FontWeight.Bold, fontSize = 16.sp,
                                textAlign = TextAlign.Center, maxLines = 1,
                                overflow = TextOverflow.Ellipsis,
                                modifier = Modifier.padding(top = 8.dp)
                            )
                        }
                        // Tapping the rate row (48dp) or long-pressing
                        // the card opens the rate sheet; tapping the
                        // card itself still opens the category.
                        Row(
                            Modifier
                                .fillMaxWidth()
                                .heightIn(min = 48.dp)
                                .clip(RoundedCornerShape(16.dp))
                                .miraClickable(role = Role.Button) {
                                    onSheet(MiraSheet.CategoryRate(category))
                                }
                                .padding(horizontal = 14.dp, vertical = 6.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column(Modifier.weight(1f)) {
                                Text(
                                    stringResource(R.string.refresh_rate),
                                    color = colors.muted, fontFamily = MiraFont,
                                    fontSize = 13.sp
                                )
                                Text(
                                    "Tap or long-press to change",
                                    color = colors.muted, fontFamily = MiraFont,
                                    fontSize = 10.5.sp
                                )
                            }
                            MiraRateTag(hz)
                        }
                    }
                }
            }
        }
    }
}

// ---------------------------------------------------------------------------
// Main screen: floating header pill + dock, App List / Categories / Settings,
// Permissions as an in-app page (exact TabActivity behaviour).
// ---------------------------------------------------------------------------

@Composable
fun MainScreen(activity: Activity, startTab: Int) {
    val colors = LocalMiraColors.current
    val searchPal = ddRememberPalette()
    val context = LocalContext.current
    var tab by rememberSaveable { mutableIntStateOf(startTab) }
    var apps by remember { mutableStateOf<List<MiraAppEntry>>(emptyList()) }
    var loading by remember { mutableStateOf(true) }
    var refreshing by remember { mutableStateOf(false) }
    var query by rememberSaveable { mutableStateOf("") }
    var chip by rememberSaveable {
        mutableStateOf(Prefs.stringSafe(Prefs.ui(context), "dr_app_chip", "all") ?: "all")
    }
    var listMode by rememberSaveable {
        mutableStateOf(Prefs.boolSafe(context, "dr_app_list_view", false))
    }
    var sheet by remember { mutableStateOf<MiraSheet?>(null) }
    var ratesTick by remember { mutableIntStateOf(0) }
    var collapsed by remember { mutableStateOf(false) }

    fun loadApps(force: Boolean, pillDone: Boolean, refreshedMsg: String) {
        if (apps.isEmpty()) loading = true
        MiraAppData.load(context, force) { result ->
            apps = result
            loading = false
            refreshing = false
            ratesTick++
            if (pillDone) UiKit.pill(context, refreshedMsg)
        }
    }
    val loadAppsState = rememberUpdatedState(::loadApps)

    // 0.12.13: switching page (or first open) never opens the
    // keyboard. Only hide it here - never clearFocus: clearing
    // the only focusable node makes Android immediately
    // re-focus the search field (rootViewRequestFocus), which
    // was the 0.12.12 launch-crash loop. The old page's field
    // leaves composition with the tab, and the new page's field
    // starts locked by its no-autofocus guard, so focus cannot
    // move to it by itself. Keyboard opens only on a tap.
    val keyboard = LocalSoftwareKeyboardController.current
    LaunchedEffect(tab) {
        try { keyboard?.hide() } catch (_: Exception) {}
    }

    LaunchedEffect(Unit) { loadAppsState.value(false, false, "") }

    // New/removed apps appear without pull-to-refresh.
    MiraPackageChangeEffect { loadAppsState.value(true, false, "") }

    // onNewIntent tab requests from TabActivity via ComposeHost.
    val tabRequest = ComposeHost.mainTabRequest.value
    LaunchedEffect(tabRequest) {
        if (tabRequest != null) {
            tab = tabRequest.first
            collapsed = false
            ratesTick++
        }
    }

    // onResume: refresh rates/service, honour appearance refresh exactly.
    val lifecycleOwner = LocalLifecycleOwner.current
    DisposableEffect(lifecycleOwner) {
        val observer = LifecycleEventObserver { _, event ->
            if (event == Lifecycle.Event.ON_RESUME) {
                val pending = Prefs.boolSafe(context,
                    "appearance_refresh_pending", false)
                if (pending) {
                    // Appearance applies live by recomposition (bug 33);
                    // never recreate, so tab/scroll/query/pill survive.
                    Prefs.ui(context).edit()
                        .putBoolean("appearance_refresh_pending", false).apply()
                }
                ratesTick++
                if (MiraAppData.consumeDirty()) {
                    loadAppsState.value(true, false, "")
                }
            }
        }
        lifecycleOwner.lifecycle.addObserver(observer)
        onDispose { lifecycleOwner.lifecycle.removeObserver(observer) }
    }

    BackHandler {
        when (tab) {
            3 -> { tab = 2; collapsed = false }
            1, 2 -> { tab = 0; collapsed = false; ratesTick++ }
            else -> if (query.isNotEmpty()) query = "" else activity.finish()
        }
    }

    fun showTab(index: Int) {
        tab = index
        collapsed = false
        ratesTick++
    }

    fun selectChip(value: String) {
        chip = value
        Prefs.ui(context).edit().putString("dr_app_chip", value).apply()
        UiKit.pill(
            context, when (value) {
                "system" -> "System apps"
                "sideloaded" -> "Sideloaded apps"
                else -> "All apps"
            }
        )
    }

    val title = when (tab) {
        0 -> stringResource(R.string.dr_app_list)
        1 -> "Categories"
        3 -> stringResource(R.string.dr_permissions)
        else -> stringResource(R.string.dr_settings_title)
    }
    val subtitle = when (tab) {
        0 -> stringResource(R.string.dr_refresh_control)
        1 -> "Refresh profiles"
        3 -> "Detection and writing engines"
        else -> "Engine, appearance and more"
    }
    // 0.12.12 floating header: the header pill overlays the
    // page like the dock - no background strip above/around it,
    // content scrolls under it (immersive status bar). Pages
    // get top content padding from the measured header height
    // (max per tab, so App List collapse never makes the list
    // jump) so the first item always starts clear of the pill.
    val density = LocalDensity.current
    // Measured header height cached per tab (fix round: a
    // per-tab reset made every switch jump and left the first
    // frame's items under the pill). First visit to a tab uses
    // a status/fontScale-aware estimate close to the real
    // pill, then the measured height takes over (floored at
    // the estimate) for every later switch.
    var headerHeightsPx by remember { mutableStateOf(IntArray(4)) }
    val statusTopDp = with(density) {
        WindowInsets.statusBars.getTop(density).toDp()
    }
    val measuredHeaderDp = with(density) {
        headerHeightsPx[tab].toDp()
    }
    // Floor at the estimate: measured height during the
    // subtitle expand animation is below final, so padding
    // must never shrink from estimate to a mid-animation
    // measurement. Estimate scales with fontScale (see
    // miraHeaderEstimateDp).
    val estimateHeaderDp = miraHeaderEstimateDp(
        statusTopDp, density.fontScale, tab == 0)
    val topContentPadding =
        maxOf(estimateHeaderDp, measuredHeaderDp) + 12.dp
    // Dock clearance from the real nav inset (fix round:
    // fixed 132dp left the last item under the pill on
    // 3-button nav): pill top is nav + 16 + 72, plus dash/
    // glow and breathing room. While the keyboard is up the
    // dock is covered, so Settings/App List end padding
    // shrinks instead of leaving a blank strip (0.12.9 rule).
    val navBottomDp = with(density) {
        WindowInsets.navigationBars.getBottom(density).toDp()
    }
    val dockClearance = navBottomDp + 112.dp
    val imeVisible = WindowInsets.ime.getBottom(density) > 0

    Box(Modifier.fillMaxSize().background(colors.bg)) {
        // Content first, full height behind header + dock.
        // Consume the status-bar inset so embedded
        // Settings/Permissions don't pad for it a second time
        // (their standalone activities still do); clearance
        // comes from topContentPadding inside each page.
        Box(
            Modifier
                .fillMaxSize()
                .consumeWindowInsets(WindowInsets.statusBars)
        ) {
            when (tab) {
                0 -> MiraAppListPage(
                    activity = activity, apps = apps, loading = loading,
                    refreshing = refreshing, query = query, chip = chip,
                    listMode = listMode, ratesTick = ratesTick,
                    onRefresh = {
                        refreshing = true
                        loadApps(true, true, "Apps refreshed")
                    },
                    onSheet = { sheet = it },
                    onScrollCollapse = { collapsed = it },
                    topContentPadding = topContentPadding,
                    bottomContentPadding =
                        if (imeVisible) 28.dp else dockClearance
                )
                1 -> MiraCategoriesPage(
                    activity = activity, apps = apps, refreshing = refreshing,
                    ratesTick = ratesTick,
                    onRefresh = {
                        refreshing = true
                        loadApps(true, true, "Categories refreshed")
                    },
                    onSheet = { sheet = it },
                    topContentPadding = topContentPadding,
                    bottomContentPadding = dockClearance
                )
                3 -> PermissionsScreen(onBack = { showTab(0) },
                    bottomContentPadding = dockClearance,
                    topContentPadding = topContentPadding)
                else -> SettingsScreen(onOpenPermissions = {
                    tab = 3
                    collapsed = false
                    ratesTick++
                }, bottomContentPadding =
                    if (imeVisible) 16.dp else dockClearance,
                    topContentPadding = topContentPadding)
            }
        }
        // Floating header pill (dr_header: dock surface, 36dp
        // radius), over the content, page background/content
        // visible on every side of it.
            Column(
                Modifier
                    .align(Alignment.TopCenter)
                    .onSizeChanged {
                        if (it.height > headerHeightsPx[tab]) {
                            headerHeightsPx = headerHeightsPx.copyOf()
                                .also { a -> a[tab] = it.height }
                        }
                    }
                    .statusBarsPadding()
                    .padding(horizontal = 20.dp)
                    .padding(top = 6.dp)
                    .fillMaxWidth()
                    .shadow(colors.glowDp.dp, RoundedCornerShape(36.dp), ambientColor = colors.accentReadable, spotColor = colors.accentReadable)
                    .clip(RoundedCornerShape(36.dp))
                    .background(colors.dock)
                    .miraBlockTouches()
                    .padding(horizontal = 16.dp)
                    .padding(top = 10.dp, bottom = 16.dp)
            ) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Box(
                        Modifier.size(38.dp).clip(CircleShape).background(colors.sage)
                            .border(1.dp, colors.outline, CircleShape),
                        contentAlignment = Alignment.Center
                    ) {
                        Image(
                            painterResource(R.drawable.dr_launcher_foreground),
                            contentDescription = null,
                            colorFilter = ColorFilter.tint(
                                colors.accentReadable, BlendMode.SrcAtop
                            ),
                            modifier = Modifier.size(36.dp)
                        )
                    }
                    Column(
                        Modifier.weight(1f).padding(start = 10.dp)
                    ) {
                        Text(
                            title, color = colors.text, fontFamily = MiraTitleFont,
                            fontWeight = FontWeight.Bold, fontSize = 32.sp,
                            letterSpacing = (-0.64).sp, maxLines = 1,
                            overflow = TextOverflow.Ellipsis
                        )
                        AnimatedVisibility(
                            visible = !(tab == 0 && collapsed),
                            enter = fadeIn(tween((220 * colors.animScale).toInt().coerceAtLeast(1))) +
                                expandVertically(tween((220 * colors.animScale).toInt().coerceAtLeast(1))),
                            exit = fadeOut(tween((180 * colors.animScale).toInt().coerceAtLeast(1))) +
                                shrinkVertically(tween((180 * colors.animScale).toInt().coerceAtLeast(1)))
                        ) {
                            Text(
                                subtitle.uppercase(), color = colors.muted,
                                fontFamily = MiraMonoFont, fontSize = 11.sp,
                                letterSpacing = 0.88.sp, maxLines = 1,
                                modifier = Modifier.height(18.dp).padding(top = 2.dp)
                            )
                        }
                    }
                    if (tab == 0) {
                        MiraIconCircle(
                            iconRes = if (listMode) R.drawable.dr_ic_apps
                            else R.drawable.dr_ic_list,
                            description = if (listMode) "Grid view" else "List view",
                            onClick = {
                                listMode = !listMode
                                Prefs.ui(context).edit()
                                    .putBoolean("dr_app_list_view", listMode).apply()
                                UiKit.pill(context, if (listMode) "List view" else "Grid view")
                            }
                        )
                        // View segment: All (home) / System (android).
                        Row(
                            Modifier
                                .padding(start = 8.dp)
                                .height(52.dp)
                                .clip(RoundedCornerShape(999.dp))
                                .background(colors.bg)
                                .border(1.dp, colors.outline, RoundedCornerShape(999.dp))
                                .padding(2.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            for ((value, iconRes, desc) in listOf(
                                Triple("all", R.drawable.dr_ic_home, "All apps"),
                                Triple("system", R.drawable.dr_ic_android, "System apps")
                            )) {
                                val selected = chip == value
                                Box(
                                    Modifier
                                        .size(48.dp)
                                        .clip(CircleShape)
                                        .background(
                                            if (selected) colors.accent.copy(alpha = 70f / 255f)
                                            else Color.Transparent
                                        )
                                        .semantics {
                                            contentDescription = desc
                                            this.selected = selected
                                            role = Role.Tab
                                        }
                                        .miraClickable(role = Role.Button) { selectChip(value) },
                                    contentAlignment = Alignment.Center
                                ) {
                                    Icon(
                                        painterResource(iconRes), contentDescription = null,
                                        tint = if (selected) colors.accentReadable
                                        else colors.muted,
                                        modifier = Modifier.size(28.dp)
                                            .alpha(if (selected) 1f else 0.75f)
                                    )
                                }
                            }
                        }
                    }
                }

                if (tab == 0) {
                    AnimatedVisibility(
                        visible = !collapsed,
                        enter = fadeIn(tween((220 * colors.animScale).toInt().coerceAtLeast(1))) +
                            expandVertically(tween((220 * colors.animScale).toInt().coerceAtLeast(1))),
                        exit = fadeOut(tween((180 * colors.animScale).toInt().coerceAtLeast(1))) +
                            shrinkVertically(tween((180 * colors.animScale).toInt().coerceAtLeast(1)))
                    ) {
                        Column {
                            // Search + filter.
                            Row(
                                Modifier.fillMaxWidth().padding(top = 10.dp),
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                DdSearchField(
                                    query,
                                    stringResource(R.string.dr_search_apps_hint),
                                    searchPal,
                                    Modifier.weight(1f)
                                ) { query = it }
                                Box(Modifier.padding(start = 10.dp)) {
                                    MiraIconCircle(
                                        iconRes = R.drawable.dr_ic_filter,
                                        description = "Filter apps",
                                        onClick = {
                                            sheet = MiraSheet.Filter
                                        }
                                    )
                                    if (remember(ratesTick) { miraFilterActive(context) }) {
                                        Box(
                                            Modifier
                                                .align(Alignment.TopEnd)
                                                .padding(top = 3.dp, end = 3.dp)
                                                .size(11.dp)
                                                .clip(CircleShape)
                                                .background(colors.accent)
                                        )
                                    }
                                }
                            }
                            // Chips All / System / Sideloaded.
                            Row(
                                Modifier.fillMaxWidth().padding(top = 8.dp),
                                horizontalArrangement = Arrangement.spacedBy(8.dp)
                            ) {
                                MiraChip(
                                    stringResource(R.string.dr_all), chip == "all",
                                    Modifier.weight(1f)
                                ) { selectChip("all") }
                                MiraChip(
                                    stringResource(R.string.dr_theme_system), chip == "system",
                                    Modifier.weight(1f)
                                ) { selectChip("system") }
                                MiraChip(
                                    stringResource(R.string.dr_sideloaded),
                                    chip == "sideloaded", Modifier.weight(1f)
                                ) { selectChip("sideloaded") }
                            }
                            MiraServiceCard(ratesTick) { ratesTick++ }
                        }
                    }
                }
            }

        Box(Modifier.align(Alignment.BottomCenter)) {
            MiraDock(tab) { showTab(it) }
        }
    }

    MiraSheetHost(
        sheet, onDismiss = { sheet = null },
        onChanged = { ratesTick++ },
        onAppsChanged = { ratesTick++; loadApps(true, false, "") },
        onOpenSheet = { sheet = it }
    )
}

// ---------------------------------------------------------------------------
// Category detail (exact CategoryDetailActivity)
// ---------------------------------------------------------------------------

@OptIn(ExperimentalMaterial3Api::class, ExperimentalFoundationApi::class)
@Composable
fun CategoryDetailScreen(activity: Activity, category: String) {
    val colors = LocalMiraColors.current
    val context = LocalContext.current
    var apps by remember { mutableStateOf<List<MiraAppEntry>>(emptyList()) }
    var loading by remember { mutableStateOf(true) }
    var refreshing by remember { mutableStateOf(false) }
    var sheet by remember { mutableStateOf<MiraSheet?>(null) }
    var ratesTick by remember { mutableIntStateOf(0) }
    val listState = rememberLazyListState()

    fun load(force: Boolean, pillDone: Boolean) {
        MiraAppData.load(context, force) { all ->
            apps = all.filter { it.category == category }
            loading = false
            refreshing = false
            ratesTick++
            if (pillDone) UiKit.pill(context, "Apps refreshed")
        }
    }
    val loadState = rememberUpdatedState(::load)
    LaunchedEffect(category) { loadState.value(false, false) }
    MiraPackageChangeEffect { loadState.value(true, false) }

    val lifecycleOwner = LocalLifecycleOwner.current
    DisposableEffect(lifecycleOwner) {
        val observer = LifecycleEventObserver { _, event ->
            if (event == Lifecycle.Event.ON_RESUME) ratesTick++
        }
        lifecycleOwner.lifecycle.addObserver(observer)
        onDispose { lifecycleOwner.lifecycle.removeObserver(observer) }
    }

    val catHz = remember(ratesTick, category) { miraRateForCategory(context, category) }
    val subtitle = if (apps.isEmpty()) "Refresh profiles · ${miraRateLabel(catHz)}"
    else "${apps.size} apps · Category rate ${miraRateLabel(catHz)}"
    val collapseF = if (listState.firstVisibleItemIndex > 0) 1f
    else (listState.firstVisibleItemScrollOffset / 240f).coerceIn(0f, 1f)

    // 0.12.12 floating header, same as the main header: pill
    // overlays the list, no background strip, first item clear
    // via measured top padding.
    val catDensity = LocalDensity.current
    // Saveable across recreation; a fresh entry uses the
    // status/fontScale-aware estimate below.
    var catHeaderHeightPx by rememberSaveable { mutableIntStateOf(0) }
    val catTopPadding = with(catDensity) {
        maxOf(
            miraHeaderEstimateDp(
                WindowInsets.statusBars.getTop(catDensity).toDp(),
                catDensity.fontScale, false),
            catHeaderHeightPx.toDp()
        ) + 12.dp
    }
    Box(Modifier.fillMaxSize().background(colors.bg)) {
        Column(Modifier.fillMaxSize()) {
            val pullState = rememberPullToRefreshState()
            CompositionLocalProvider(LocalOverscrollConfiguration provides null) {
                PullToRefreshBox(
                    isRefreshing = refreshing,
                    onRefresh = { refreshing = true; load(true, true) },
                    state = pullState,
                    modifier = Modifier.weight(1f).fillMaxWidth(),
                    indicator = {
                        if (refreshing || pullState.distanceFraction > 0f) {
                            MiraWavePill(
                                label = "Refreshing apps",
                                pull = pullState.distanceFraction,
                                spinning = refreshing,
                                modifier = Modifier
                                    .align(Alignment.TopCenter)
                                    .padding(top = catTopPadding)
                            )
                        }
                    }
                ) {
                    if (loading && apps.isEmpty()) {
                        Box(Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
                            CircularProgressIndicator(
                                color = colors.accentReadable,
                                modifier = Modifier.size(48.dp)
                            )
                        }
                    } else {
                        LazyColumn(
                            state = listState,
                            modifier = Modifier.fillMaxSize(),
                            contentPadding = PaddingValues(
                                start = 16.dp, end = 16.dp,
                                top = catTopPadding, bottom = 128.dp
                            ),
                            verticalArrangement = Arrangement.spacedBy(8.dp)
                        ) {
                            listItems(apps, key = { it.pkg }) { app ->
                                val hz = miraRateForApp(context, app.pkg)
                                val effective = if (hz > 0) hz else catHz
                                MiraAppRow(
                                    app, hz, effective,
                                    overridden = hz > 0 && catHz > 0 && hz != catHz,
                                    onClick = {
                                        sheet = MiraSheet.AppRate(app)
                                    },
                                    onLongClick = {
                                        sheet = MiraSheet.AppOptions(app)
                                    }
                                )
                            }
                        }
                    }
                }
            }
        }
            // Header card (dr_cat_header), tap opens the category rate sheet.
            Row(
                Modifier
                    .align(Alignment.TopCenter)
                    .onSizeChanged { catHeaderHeightPx = it.height }
                    .statusBarsPadding()
                    .padding(horizontal = 20.dp)
                    .padding(top = 6.dp)
                    .fillMaxWidth()
                    .shadow(colors.glowDp.dp, RoundedCornerShape(36.dp), ambientColor = colors.accentReadable, spotColor = colors.accentReadable)
                    .clip(RoundedCornerShape(36.dp))
                    .background(colors.dock)
                    .miraClickable(role = Role.Button) {
                        sheet = MiraSheet.CategoryRate(category)
                    }
                    .padding(horizontal = 16.dp)
                    .padding(top = 10.dp, bottom = 16.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Box(
                    Modifier.size(38.dp).clip(CircleShape).background(colors.sage)
                        .border(1.dp, colors.outline, CircleShape),
                    contentAlignment = Alignment.Center
                ) {
                    Icon(
                        painterResource(miraCategoryIconRes(category)),
                        contentDescription = null, tint = colors.accentReadable,
                        modifier = Modifier.size(24.dp)
                    )
                }
                Column(Modifier.weight(1f).padding(start = 10.dp)) {
                    Text(
                        category, color = colors.text, fontFamily = MiraTitleFont,
                        fontWeight = FontWeight.Bold, fontSize = 32.sp,
                        letterSpacing = (-0.64).sp, maxLines = 1,
                        overflow = TextOverflow.Ellipsis,
                        modifier = Modifier.scale(1f - collapseF * 0.12f)
                    )
                    Text(
                        subtitle.uppercase(), color = colors.muted,
                        fontFamily = MiraMonoFont, fontSize = 11.sp,
                        letterSpacing = 0.88.sp, maxLines = 1,
                        overflow = TextOverflow.Ellipsis,
                        modifier = Modifier.height(18.dp).padding(top = 2.dp)
                            .alpha(1f - collapseF)
                    )
                }
            }

        // FAB (mini, accent): category rate sheet.
        Box(
            Modifier
                .align(Alignment.BottomEnd)
                .navigationBarsPadding()
                .padding(end = 24.dp, bottom = 24.dp)
                .size(48.dp)
                .shadow(colors.glowDp.dp, RoundedCornerShape(16.dp), ambientColor = colors.accentReadable, spotColor = colors.accentReadable)
                .clip(RoundedCornerShape(16.dp))
                .background(colors.accent)
                .miraClickable(role = Role.Button) {
                    sheet = MiraSheet.CategoryRate(category)
                }
                .semantics {
                    contentDescription =
                        context.getString(R.string.category_fab_description)
                },
            contentAlignment = Alignment.Center
        ) {
            Icon(
                painterResource(R.drawable.dr_ic_refresh), contentDescription = null,
                tint = colors.onAccent, modifier = Modifier.size(24.dp)
            )
        }
    }

    MiraSheetHost(
        sheet, onDismiss = { sheet = null },
        onChanged = { ratesTick++ },
        onAppsChanged = { ratesTick++; load(true, false) },
        onOpenSheet = { sheet = it }
    )
}
