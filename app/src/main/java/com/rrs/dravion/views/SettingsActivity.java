package com.rrs.dravion.views;

import android.content.Intent;
import android.os.Bundle;

import androidx.activity.ComponentActivity;

import com.rrs.dravion.EventLog;
import com.rrs.dravion.compose.ComposeHost;
import com.rrs.dravion.ui.Backup;
import com.rrs.dravion.ui.UiKit;

/** Settings host: Compose screen via ComposeHost, Backup picker results. */
public class SettingsActivity extends ComponentActivity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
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
}
