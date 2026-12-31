package com.rrs.dravion.compose

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.provider.Settings
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.mutableStateOf
import androidx.compose.ui.Modifier
import com.rrs.dravion.EventLog
import com.rrs.dravion.MainApplication
import com.rrs.dravion.Prefs

/**
 * Bridge for the Java activities: each setX() installs MiraTheme + the
 * Compose screen with setContent. Settings / Permissions / Diagnostics
 * screens come from Child D (compose package):
 *   @Composable fun SettingsScreen(onOpenPermissions: () -> Unit)
 *   @Composable fun PermissionsScreen()
 *   @Composable fun DiagnosticsScreen()
 */
object ComposeHost {

    /** Tab request from TabActivity.onNewIntent: (tab, nonce). */
    val mainTabRequest = mutableStateOf<Pair<Int, Long>?>(null)

    /**
     * Crash handoff for the Diagnostics screen: the fresh crash info
     * while its card is undismissed, null otherwise. Diagnostics also
     * reads the pending flag + info from prefs, so the card survives
     * process death; Dismiss clears both.
     */
    val crashHandoff = mutableStateOf<String?>(null)

    /**
     * Launch-time crash check (MainApplication owns the rules): a
     * report from a previous version is cleared quietly and never
     * forces Diagnostics; a fresh crash forces it exactly once.
     * Returns true when the caller should open Diagnostics now.
     */
    private fun consumeCrash(a: Activity): Boolean {
        val result = MainApplication.consumeCrashForLaunch(a)
        crashHandoff.value =
            if (MainApplication.crashPending(a))
                try { Prefs.stringSafe(Prefs.ui(a), "crash_info227", null) }
                catch (_: Exception) { null }
            else null
        return result == MainApplication.CRASH_FRESH
    }

    private fun openDiagnosticsForCrash(a: Activity) {
        try {
            a.startActivity(
                Intent().setClassName(a, "com.rrs.dravion.views.DiagnosticsActivity")
                    .putExtra("dr_crash", true)
                    .putExtra("dr_show_backup", true)
            )
        } catch (e: Exception) {
            EventLog.log(a, "E", "Crash",
                "Diagnostics open after crash failed ${e.message}")
        }
    }

    /** First-open defaults, exact UiKit.ensureDefaults keys/values. */
    @JvmStatic
    fun ensureDefaults(c: Context) {
        try {
            val p = Prefs.ui(c)
            val e = p.edit()
            var dirty = false
            fun put(key: String, block: () -> Unit) {
                if (!p.contains(key)) { block(); dirty = true }
            }
            // Legacy theme (bug 53): an old appearance_mode=dark must be
            // respected, never overwritten by the light first-open seed.
            put("dr_theme") {
                val legacy = Prefs.stringSafe(p, "appearance_mode", null)
                    ?.lowercase()?.trim()
                e.putString("dr_theme",
                    if (legacy == "dark" || legacy == "light" ||
                        legacy == "system" || legacy == "amoled") legacy
                    else "light")
            }
            put("dr_accent") { e.putString("dr_accent", "lime") }
            put("dr_dynamic") { e.putBoolean("dr_dynamic", false) }
            put("dr_amoled") { e.putBoolean("dr_amoled", false) }
            put("dr_motion_fx") { e.putBoolean("dr_motion_fx", true) }
            put("dr_ripple_fx") { e.putBoolean("dr_ripple_fx", true) }
            put("dr_haptic_fx") { e.putBoolean("dr_haptic_fx", false) }
            put("dr_service_on") { e.putBoolean("dr_service_on", true) }
            put("dr_boot_autostart") { e.putBoolean("dr_boot_autostart", true) }
            put("dr_grid_density") { e.putString("dr_grid_density", "default") }
            if (dirty) e.apply()
        } catch (_: Exception) {
        }
    }

    private fun needsFirstRunPermissions(a: Activity): Boolean {
        if (Prefs.boolSafe(a, "dr_perm_page_seen", false)) return false
        val detection = try {
            Settings.Secure.getString(
                a.contentResolver, Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES
            )?.contains(a.packageName) == true
        } catch (_: Exception) { false } || miraHasUsageAccess(a)
        val writing = Settings.System.canWrite(a)
        return !detection || !writing
    }

    /** Main screen with exact TabActivity start-tab logic. */
    @JvmStatic
    fun setMain(a: Activity) {
        ensureDefaults(a)
        if (consumeCrash(a)) openDiagnosticsForCrash(a)
        val page = a.intent?.getStringExtra("page")
        val startTabExtra = a.intent?.getIntExtra("tab", -1) ?: -1
        val startTab = when {
            page == "permissions" -> 3
            page == "settings" || startTabExtra == 2 -> 2
            startTabExtra in 0..1 -> startTabExtra
            needsFirstRunPermissions(a) -> {
                Prefs.ui(a).edit().putBoolean("dr_perm_page_seen", true).apply()
                3
            }
            else -> 0
        }
        if (miraServiceOn(a)) miraStartMonitor(a)
        EventLog.log(a, "I", "Tab", "TabActivity opened tab=$startTab")
        (a as ComponentActivity).setContent {
            MiraTheme {
                Box(Modifier.fillMaxSize().background(LocalMiraColors.current.bg)) {
                    MainScreen(a, startTab)
                }
            }
        }
    }

    /** TabActivity.onNewIntent: switch the embedded page without recreating. */
    @JvmStatic
    fun onMainNewIntent(a: Activity) {
        val tab = when (a.intent?.getStringExtra("page")) {
            "permissions" -> 3
            "settings" -> 2
            else -> a.intent?.getIntExtra("tab", -1) ?: -1
        }
        if (tab in 0..3) {
            mainTabRequest.value = tab to System.nanoTime()
        }
    }

    @JvmStatic
    fun setSettings(a: Activity) {
        ensureDefaults(a)
        if (consumeCrash(a)) openDiagnosticsForCrash(a)
        (a as ComponentActivity).setContent {
            MiraTheme {
                Box(Modifier.fillMaxSize().background(LocalMiraColors.current.bg)) {
                    SettingsScreen(onOpenPermissions = {
                        a.startActivity(
                            Intent().setClassName(
                                a, "com.rrs.dravion.views.PermissionsActivity"
                            )
                        )
                    })
                }
            }
        }
    }

    @JvmStatic
    fun setPermissions(a: Activity) {
        ensureDefaults(a)
        if (consumeCrash(a)) openDiagnosticsForCrash(a)
        Prefs.ui(a).edit().putBoolean("dr_perm_page_seen", true).apply()
        (a as ComponentActivity).setContent {
            MiraTheme {
                Box(Modifier.fillMaxSize().background(LocalMiraColors.current.bg)) {
                    PermissionsScreen()
                }
            }
        }
    }

    @JvmStatic
    fun setDiagnostics(a: Activity) {
        ensureDefaults(a)
        // Already on Diagnostics: consume the flag, keep crash_info227 +
        // crashHandoff for the info/backup card (bug 50).
        consumeCrash(a)
        (a as ComponentActivity).setContent {
            MiraTheme {
                Box(Modifier.fillMaxSize().background(LocalMiraColors.current.bg)) {
                    DiagnosticsScreen()
                }
            }
        }
    }

    @JvmStatic
    fun setCategoryDetail(a: Activity, category: String) {
        ensureDefaults(a)
        if (consumeCrash(a)) openDiagnosticsForCrash(a)
        (a as ComponentActivity).setContent {
            MiraTheme {
                Box(Modifier.fillMaxSize().background(LocalMiraColors.current.bg)) {
                    CategoryDetailScreen(a, category)
                }
            }
        }
    }

    @JvmStatic
    fun setTutorial(a: Activity) {
        ensureDefaults(a)
        if (consumeCrash(a)) openDiagnosticsForCrash(a)
        (a as ComponentActivity).setContent {
            MiraTheme {
                Box(Modifier.fillMaxSize().background(LocalMiraColors.current.bg)) {
                    TutorialScreen(a)
                }
            }
        }
    }
}
