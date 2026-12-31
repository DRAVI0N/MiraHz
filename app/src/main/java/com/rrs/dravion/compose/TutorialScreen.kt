package com.rrs.dravion.compose

import android.app.Activity
import android.content.Intent
import android.provider.Settings
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Checkbox
import androidx.compose.material3.CheckboxDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.rrs.dravion.Engine
import com.rrs.dravion.EventLog
import com.rrs.dravion.Prefs
import com.rrs.dravion.R
import com.rrs.dravion.shizuku.ShizukuShell
import com.rrs.dravion.ui.UiKit
import com.rrs.dravion.wireless.DravionWireless
import kotlinx.coroutines.launch

private data class MiraTutorialPage(
    val icon: Int,
    val title: String,
    val description: String,
    val checkbox: String? = null
)

/** Exact tutorial steps (TutorialActivity pages). */
private val MIRA_TUTORIAL_PAGES = listOf(
    MiraTutorialPage(
        R.drawable.dr_ic_leaf, "Welcome to MiraHz",
        "MiraHz sets the refresh rate per app: 60Hz to save battery, 90Hz balanced, " +
            "120Hz for games. Apps you do not configure stay on Auto."
    ),
    MiraTutorialPage(
        R.drawable.dr_ic_accessibility, "Detection engine",
        "MiraHz needs to know which app is in front. Accessibility detects instantly " +
            "with the best battery saving. Usage Access checks every half second. One is enough.",
        checkbox = "I understand MiraHz reads the foreground app name for detection"
    ),
    MiraTutorialPage(
        R.drawable.dr_ic_tune, "Writing engine",
        "Modify system settings is the main rate writer: direct, instant, no extra app, " +
            "best battery. Wireless debugging and Shizuku are optional backups."
    ),
    MiraTutorialPage(
        R.drawable.dr_ic_apps, "Per-app rates",
        "Open the App List and tap an app to pick Auto, 60Hz, 90Hz or 120Hz. " +
            "Categories can set a rate for whole groups like Games at once."
    ),
    MiraTutorialPage(
        R.drawable.dr_ic_shield, "Permissions",
        "Next, grant one detection permission and one writing permission. " +
            "Then turn the Service on and MiraHz applies rates instantly.",
        checkbox = "Take me to Permissions"
    )
)

@OptIn(ExperimentalFoundationApi::class)
@Composable
fun TutorialScreen(activity: Activity) {
    val colors = LocalMiraColors.current
    val context = LocalContext.current
    val pages = MIRA_TUTORIAL_PAGES
    val pagerState = rememberPagerState(pageCount = { pages.size })
    val scope = rememberCoroutineScope()
    // Checkbox gate starts UNchecked (bug 44) and survives rotation (47).
    var checkedMask by rememberSaveable { mutableIntStateOf(0) }
    fun isChecked(i: Int) = (checkedMask shr i) and 1 == 1
    fun setChecked(i: Int, v: Boolean) {
        checkedMask = if (v) checkedMask or (1 shl i)
            else checkedMask and (1 shl i).inv()
    }

    fun finishTutorial() {
        Prefs.ui(context).edit().putBoolean("dr_tutorial_seen", true).apply()
        EventLog.log(context, "I", "Tutorial", "Tutorial finished")
        val detectionReady = miraAccessibilityOn(context) || miraHasUsageAccess(context)
        val writerReady = Settings.System.canWrite(context) ||
            DravionWireless.isConnected() || ShizukuShell.ready(context)
        try {
            if (detectionReady && writerReady) {
                miraStartMonitor(context)
                Thread { Engine.refresh(context.applicationContext) }.start()
                UiKit.pill(context, "MiraHz is ready")
                activity.startActivity(
                    Intent().setClassName(activity, "com.rrs.dravion.views.TabActivity")
                        .addFlags(
                            Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_SINGLE_TOP
                        )
                )
            } else {
                UiKit.pill(context, "Grant one detection and one writing permission")
                activity.startActivity(
                    Intent().setClassName(
                        activity, "com.rrs.dravion.views.PermissionsActivity"
                    )
                )
            }
        } catch (e: Exception) {
            EventLog.log(
                context, "E", "Tutorial",
                "finish failed ${e.javaClass.simpleName} ${e.message}"
            )
            try {
                activity.startActivity(Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS))
            } catch (_: Exception) {
            }
        }
        activity.finish()
    }

    Column(Modifier.fillMaxSize().background(colors.bg)) {
        val gatePage = pages[pagerState.currentPage]
        val gateOk = gatePage.checkbox == null || isChecked(pagerState.currentPage)
        HorizontalPager(
            state = pagerState,
            // Swipe cannot bypass an unticked checkbox gate (bug 44);
            // Back/Next buttons still move programmatically.
            userScrollEnabled = gateOk,
            modifier = Modifier.weight(1f).fillMaxWidth().statusBarsPadding()
        ) { position ->
            val page = pages[position]
            Column(
                Modifier
                    .fillMaxSize()
                    .verticalScroll(rememberScrollState())
                    .padding(horizontal = 32.dp, vertical = 24.dp),
                horizontalAlignment = Alignment.CenterHorizontally
            ) {
                // Fixed spacer: Spacer(weight) inside a verticalScroll
                // Column has infinite height and crashes (bug 44).
                Spacer(Modifier.height(32.dp))
                Box(
                    Modifier.size(112.dp).clip(CircleShape).background(colors.sage),
                    contentAlignment = Alignment.Center
                ) {
                    Icon(
                        painterResource(page.icon), contentDescription = page.title,
                        tint = colors.accentReadable, modifier = Modifier.size(64.dp)
                    )
                }
                Text(
                    page.title, color = colors.text, fontFamily = MiraFont,
                    fontWeight = FontWeight.Bold, fontSize = 30.sp,
                    textAlign = TextAlign.Center,
                    modifier = Modifier.padding(top = 20.dp, bottom = 20.dp)
                )
                Text(
                    page.description, color = colors.muted, fontFamily = MiraFont,
                    fontSize = 16.sp, textAlign = TextAlign.Center
                )
                if (page.checkbox != null) {
                    Column(
                        Modifier.padding(top = 20.dp),
                        horizontalAlignment = Alignment.CenterHorizontally
                    ) {
                        Row(
                            Modifier
                                .miraClickable(role = Role.Checkbox) {
                                    setChecked(position, !isChecked(position))
                                }
                                .padding(vertical = 4.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Checkbox(
                                checked = isChecked(position),
                                // Row handles the tap (and buzz); the box
                                // itself is decorative (0.12.6).
                                onCheckedChange = null,
                                colors = CheckboxDefaults.colors(
                                    checkedColor = colors.accentReadable,
                                    checkmarkColor = Color(miraOnColor(
                                        android.graphics.Color.argb(255,
                                            (colors.accentReadable.red * 255).toInt(),
                                            (colors.accentReadable.green * 255).toInt(),
                                            (colors.accentReadable.blue * 255).toInt()))),
                                    uncheckedColor = colors.muted
                                )
                            )
                            Text(
                                page.checkbox, color = colors.text, fontFamily = MiraFont,
                                fontSize = 14.sp
                            )
                        }
                        Text(
                            stringResource(R.string.usage_access_cannot_continue),
                            color = colors.muted, fontFamily = MiraFont, fontSize = 14.sp,
                            textAlign = TextAlign.Center,
                            modifier = Modifier.padding(top = 20.dp)
                        )
                        Box(
                            Modifier
                                .padding(top = 8.dp)
                                .heightIn(min = 48.dp)
                                .clip(RoundedCornerShape(999.dp))
                                .miraClickable(role = Role.Button) { activity.finish() }
                                .padding(horizontal = 16.dp, vertical = 12.dp),
                            contentAlignment = Alignment.Center
                        ) {
                            Text(
                                stringResource(R.string.exit_app),
                                color = if (colors.dark) Color(0xFFFF8A80)
                                    else Color(0xFFB3261E), fontFamily = MiraFont,
                                fontWeight = FontWeight.Bold, fontSize = 14.sp
                            )
                        }
                    }
                }
                Spacer(Modifier.height(24.dp))
                // Page dots.
                Row(
                    Modifier.padding(top = 16.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    for (i in pages.indices) {
                        Box(
                            Modifier
                                .padding(horizontal = 3.dp)
                                .size(if (i == pagerState.currentPage) 10.dp else 7.dp)
                                .clip(CircleShape)
                                .background(
                                    if (i == pagerState.currentPage) colors.accentReadable
                                    else colors.outline
                                )
                        )
                    }
                }
            }
        }
        Box(Modifier.fillMaxWidth().height(1.dp).background(colors.outline))
        Row(
            Modifier
                .fillMaxWidth()
                .navigationBarsPadding()
                .padding(horizontal = 16.dp, vertical = 8.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            val i = pagerState.currentPage
            Box(
                Modifier
                    .alpha(if (i == 0) 0f else 1f)
                    .heightIn(min = 48.dp)
                    .clip(RoundedCornerShape(999.dp))
                    .miraClickable(enabled = i > 0, role = Role.Button) {
                        scope.launch { pagerState.animateScrollToPage(i - 1) }
                    }
                    .padding(horizontal = 16.dp, vertical = 12.dp),
                contentAlignment = Alignment.Center
            ) {
                Text(
                    stringResource(R.string.back), color = colors.accentReadable,
                    fontFamily = MiraFont, fontWeight = FontWeight.Bold, fontSize = 16.sp
                )
            }
            Spacer(Modifier.weight(1f))
            val nextOk = pages[i].checkbox == null || isChecked(i)
            Box(
                Modifier
                    .alpha(if (nextOk) 1f else 0.45f)
                    .heightIn(min = 48.dp)
                    .clip(RoundedCornerShape(999.dp))
                    .miraClickable(role = Role.Button) {
                        if (!nextOk) {
                            UiKit.pill(context,
                                "Please tick the box above to continue")
                        } else if (i < pages.lastIndex) {
                            scope.launch { pagerState.animateScrollToPage(i + 1) }
                        } else {
                            finishTutorial()
                        }
                    }
                    .padding(horizontal = 16.dp, vertical = 12.dp),
                contentAlignment = Alignment.Center
            ) {
                Text(
                    if (i == pages.lastIndex) "Get started"
                    else stringResource(R.string.next),
                    color = if (nextOk) colors.accentReadable else colors.muted,
                    fontFamily = MiraFont,
                    fontWeight = FontWeight.Bold, fontSize = 16.sp
                )
            }
        }
    }
}
