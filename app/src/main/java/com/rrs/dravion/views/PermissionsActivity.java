package com.rrs.dravion.views;

import android.os.Bundle;
import android.widget.FrameLayout;

import androidx.activity.ComponentActivity;

import com.rrs.dravion.EventLog;
import com.rrs.dravion.WindowRate;
import com.rrs.dravion.Prefs;
import com.rrs.dravion.compose.ComposeHost;
import com.rrs.dravion.ui.UiKit;

/** Permissions host: Compose screen via ComposeHost. The screen itself
 *  refreshes statuses on resume and while open. */
public class PermissionsActivity extends ComponentActivity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        // 0.12.14: own-window vote (held rate over a forced
        // app, Auto normally) before content is set.
        WindowRate.apply(this);
        Prefs.ui(this).edit().putBoolean("dr_perm_page_seen", true).apply();
        try {
            ComposeHost.setPermissions(this);
        } catch (Exception e) {
            EventLog.log(this, "E", "Permissions",
                    "Permissions onCreate failed " + e.getClass().getSimpleName()
                            + " " + e.getMessage());
            setContentView(new FrameLayout(this));
            UiKit.pill(this, "Permissions layout is missing");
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
}
