package com.rrs.dravion.views;

import android.content.Intent;
import android.os.Bundle;

import androidx.activity.ComponentActivity;

import com.rrs.dravion.EventLog;
import com.rrs.dravion.WindowRate;
import com.rrs.dravion.compose.ComposeHost;
import com.rrs.dravion.ui.Backup;

/**
 * Main screen: floating header pill + dock, App List / Categories / Settings,
 * Permissions as an in-app page. UI is Compose (MainScreen via ComposeHost);
 * this Java activity only owns the window and launch order.
 */
public class TabActivity extends ComponentActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        // Crash-safe launch order: defaults first (guarded), then super,
        // then own-window rate vote (0.12.14), then Compose content.
        ComposeHost.ensureDefaults(this);
        super.onCreate(savedInstanceState);
        WindowRate.apply(this);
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
        WindowRate.resume(this);
    }

    @Override
    protected void onPause() {
        WindowRate.pause(this);
        super.onPause();
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode,
                                    Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        // Chowkidar B1: Settings tab backup sheet launches the file
        // picker from this activity; without forwarding, the result
        // was dropped (empty export file, silent failed restore).
        Backup.onResult(this, requestCode, resultCode, data);
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        ComposeHost.onMainNewIntent(this);
    }

}
