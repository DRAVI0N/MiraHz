package com.rrs.dravion.views;

import android.os.Bundle;

import androidx.activity.ComponentActivity;

import com.rrs.dravion.EventLog;
import com.rrs.dravion.compose.ComposeHost;

/**
 * First-run tutorial pager. UI is Compose (TutorialScreen, exact steps).
 */
public class TutorialActivity extends ComponentActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        // Crash-safe launch order: defaults first (guarded), then super,
        // then own-window 120Hz, then Compose content.
        ComposeHost.ensureDefaults(this);
        super.onCreate(savedInstanceState);
        TabActivity.request120(this);
        try {
            ComposeHost.setTutorial(this);
        } catch (Exception e) {
            EventLog.log(this, "E", "Tutorial",
                    "setTutorial failed " + e.getClass().getSimpleName()
                            + " " + e.getMessage());
            throw e;
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        TabActivity.request120(this);
    }
}
