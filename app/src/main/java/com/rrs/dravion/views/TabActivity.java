package com.rrs.dravion.views;

import android.app.Activity;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.Display;
import android.view.WindowManager;

import androidx.activity.ComponentActivity;

import com.rrs.dravion.EventLog;
import com.rrs.dravion.compose.ComposeHost;

/**
 * Main screen: floating header pill + dock, App List / Categories / Settings,
 * Permissions as an in-app page. UI is Compose (MainScreen via ComposeHost);
 * this Java activity only owns the window and launch order.
 */
public class TabActivity extends ComponentActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        // Crash-safe launch order: defaults first (guarded), then super,
        // then own-window 120Hz, then Compose content.
        ComposeHost.ensureDefaults(this);
        super.onCreate(savedInstanceState);
        request120(this);
        try {
            ComposeHost.setMain(this);
        } catch (Exception e) {
            EventLog.log(this, "E", "Tab",
                    "setMain failed " + e.getClass().getSimpleName() + " " + e.getMessage());
            throw e;
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        request120(this);
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        ComposeHost.onMainNewIntent(this);
    }

    /** Ask the panel for its fastest mode for this window only.
     *  0.12.0: same resolution as the current mode (picking the
     *  globally fastest mode could drop a 1440p120 phone to
     *  1080p165), and preferredRefreshRate follows the panel max
     *  instead of capping a 144/165Hz panel at 120. */
    public static void request120(Activity a) {
        try {
            WindowManager.LayoutParams lp = a.getWindow().getAttributes();
            float want = 120f;
            if (Build.VERSION.SDK_INT >= 30) {
                Display display = a.getDisplay();
                if (display == null) {
                    //noinspection deprecation
                    display = a.getWindowManager().getDefaultDisplay();
                }
                Display.Mode best = null;
                if (display != null) {
                    Display.Mode cur = display.getMode();
                    for (Display.Mode mode : display.getSupportedModes()) {
                        if (cur != null
                                && (mode.getPhysicalWidth() != cur.getPhysicalWidth()
                                || mode.getPhysicalHeight() != cur.getPhysicalHeight())) {
                            continue;
                        }
                        if (mode.getRefreshRate() >= 89.5f
                                && (best == null
                                || mode.getRefreshRate() > best.getRefreshRate())) {
                            best = mode;
                        }
                    }
                }
                if (best != null && best.getRefreshRate() >= 119.5f) {
                    lp.preferredDisplayModeId = best.getModeId();
                    want = best.getRefreshRate();
                }
            }
            lp.preferredRefreshRate = want;
            a.getWindow().setAttributes(lp);
        } catch (Exception ignored) {
        }
    }
}
