package com.rrs.dravion.views;

import android.os.Bundle;

import androidx.activity.ComponentActivity;

import com.rrs.dravion.EventLog;
import com.rrs.dravion.compose.ComposeHost;

/**
 * Category detail: header card, app list, FAB opens the per-category rate
 * sheet, pull-to-refresh wave pill. UI is Compose (CategoryDetailScreen).
 * Intent extra: "category" (also accepts "category_name" / "name").
 */
public class CategoryDetailActivity extends ComponentActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        ComposeHost.ensureDefaults(this);
        super.onCreate(savedInstanceState);
        TabActivity.request120(this);
        String category = getIntent() != null ? getIntent().getStringExtra("category") : null;
        if (category == null && getIntent() != null) {
            category = getIntent().getStringExtra("category_name");
        }
        if (category == null && getIntent() != null) {
            category = getIntent().getStringExtra("name");
        }
        if (category == null) {
            category = "Others";
        }
        try {
            ComposeHost.setCategoryDetail(this, category);
        } catch (Exception e) {
            EventLog.log(this, "E", "Category",
                    "setCategoryDetail failed " + e.getClass().getSimpleName()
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
