package com.rrs.dravion.views;

import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;

import androidx.activity.ComponentActivity;

import com.rrs.dravion.EventLog;
import com.rrs.dravion.WindowRate;
import com.rrs.dravion.compose.ComposeHost;
import com.rrs.dravion.ui.Backup;
import com.rrs.dravion.ui.UiKit;

import java.io.OutputStream;
import java.nio.charset.StandardCharsets;

/** Diagnostics host: Compose screen via ComposeHost. Log export
 *  (7103, chronological, all entries) and Backup picker results. */
public class DiagnosticsActivity extends ComponentActivity {
    public static final int REQ_EXPORT = 7103;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        // 0.12.14: own-window vote (held rate over a forced
        // app, Auto normally) before content is set.
        WindowRate.apply(this);
        try {
            ComposeHost.setDiagnostics(this);
        } catch (Exception e) {
            EventLog.log(this, "E", "Diagnostics",
                    "create failed " + e.getClass().getSimpleName()
                            + " " + e.getMessage());
            UiKit.pill(this, "Could not open Diagnostics");
            finish();
        }
    }

    @Override
    @Deprecated
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (!onDiagResult(requestCode, resultCode, data)) {
            Backup.onResult(this, requestCode, resultCode, data);
        }
    }

    private boolean onDiagResult(int requestCode, int resultCode, Intent data) {
        if (requestCode != REQ_EXPORT) return false;
        Uri uri = data != null ? data.getData() : null;
        if (resultCode == RESULT_OK && uri != null) {
            new Thread(() -> {
                String msg;
                try {
                    String text = EventLog.read(this);
                    if (text == null) text = "";
                    while (text.endsWith("\n")) {
                        text = text.substring(0, text.length() - 1);
                    }
                    OutputStream out = getContentResolver().openOutputStream(uri, "wt");
                    if (out == null) throw new IllegalStateException("could not open file");
                    try {
                        out.write(text.getBytes(StandardCharsets.UTF_8));
                    } finally {
                        out.close();
                    }
                    EventLog.log(this, "I", "Diagnostics",
                            "Log exported (" + text.length() + " chars)");
                    msg = "Log exported";
                } catch (Exception e) {
                    EventLog.log(this, "E", "Diagnostics",
                            "export failed " + e.getClass().getSimpleName()
                                    + " " + e.getMessage());
                    msg = "Export failed: " + (e.getMessage() != null
                            ? e.getMessage() : e.getClass().getSimpleName());
                }
                String result = msg;
                runOnUiThread(() -> UiKit.pill(this, result));
            }).start();
        }
        return true;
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
