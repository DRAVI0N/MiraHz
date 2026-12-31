package com.rrs.dravion.views;

import android.content.Intent;
import android.os.Bundle;

import androidx.activity.ComponentActivity;

import com.rrs.dravion.EventLog;
import com.rrs.dravion.WindowRate;
import com.rrs.dravion.compose.ComposeHost;
import com.rrs.dravion.ui.Backup;
import com.rrs.dravion.ui.UiKit;

/** Settings host: Compose screen via ComposeHost, Backup picker results. */
public class SettingsActivity extends ComponentActivity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        // 0.12.14: own-window vote (held rate over a forced
        // app, Auto normally) before content is set.
        WindowRate.apply(this);
        try {
            ComposeHost.setSettings(this);
        } catch (Exception e) {
            EventLog.log(this, "E", "Settings",
                    "settings bind failed " + e.getClass().getSimpleName()
                            + " " + e.getMessage());
            UiKit.pill(this, "Could not open Settings");
        }
    }

    @Override
    @Deprecated
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        Backup.onResult(this, requestCode, resultCode, data);
    }

    @Override
    protected void onResume() {
        super.onResume();
        WindowRate.resume(this);
    }

    @Override
    protected void onPause() {
        WindowRate.pause(this);
        super.onPause();
    }
}
