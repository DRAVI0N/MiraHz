package com.rrs.dravion.services;

import android.graphics.drawable.Icon;
import android.service.quicksettings.Tile;
import android.service.quicksettings.TileService;
import android.widget.Toast;

import com.rrs.dravion.Engine;
import com.rrs.dravion.EventLog;
import com.rrs.dravion.Prefs;
import com.rrs.dravion.R;
import com.rrs.dravion.Writers;
import com.rrs.dravion.ui.UiKit;

/**
 * Quick Settings tile: each tap cycles the foreground app's rate
 * Auto -> 60 -> 90 -> 120 -> Auto and saves it as that app's rate.
 * Bug27: the pill tells the truth — "applied" only after the async
 * apply actually succeeded at that Hz; Service OFF / no writer /
 * rule override are reported as saved-not-applied instead.
 */
public class TileSwitcherService extends TileService {

    /** 0.12.0: 144/165 join the cycle only on panels that have them. */
    private int[] cycleRates() {
        int max = com.rrs.dravion.ui.DisplayCheck.panelMaxHz(this);
        if (max >= 165) return new int[]{0, 60, 90, 120, 144, 165};
        if (max >= 144) return new int[]{0, 60, 90, 120, 144};
        return new int[]{0, 60, 90, 120};
    }

    @Override
    public void onTileAdded() {
        super.onTileAdded();
        EventLog.log(this, "I", "Tile", "Tile added");
        updateTile();
    }

    @Override
    public void onTileRemoved() {
        EventLog.log(this, "I", "Tile", "Tile removed");
        super.onTileRemoved();
    }

    @Override
    public void onStartListening() {
        super.onStartListening();
        updateTile();
    }

    @Override
    public void onClick() {
        super.onClick();
        if (isLocked()) {
            unlockAndRun(this::cycle);
        } else {
            cycle();
        }
    }

    private String foregroundPkg() {
        String known = Engine.foregroundPkg;
        if (!known.isEmpty() && !known.equals(getPackageName())
                && !"com.android.systemui".equals(known)) return known;
        String usage = Engine.usageForeground(this);
        if (usage == null) usage = "";
        return (usage.equals(getPackageName()) || "com.android.systemui".equals(usage))
                ? "" : usage;
    }

    private void cycle() {
        String pkg = foregroundPkg();
        if (pkg.isEmpty()) {
            pill("Open an app first");
            EventLog.log(this, "W", "Tile", "Tile tap with no foreground app known");
            updateTile();
            return;
        }
        int current = Prefs.rateForApp(this, pkg);
        int[] cycle = cycleRates();
        int index = 0;
        for (int i = 0; i < cycle.length; i++) {
            if (cycle[i] == current) { index = i; break; }
        }
        int next = cycle[(index + 1) % cycle.length];
        Prefs.setRateApp(this, pkg, next);
        EventLog.log(this, "I", "Tile",
                "Tile cycle " + pkg + " " + label(current) + " -> " + label(next));
        if (!Prefs.serviceOn(this)) {
            pill(label(next) + " saved · Service off");
            updateTile();
            return;
        }
        Engine.setForegroundPkg(pkg);
        // Async result check (Bug27): pill only after the lane write.
        Engine.applyForAsync(this, pkg, true, (ok, hz) -> {
            if (ok && hz == next) {
                pill(next <= 0 ? "Auto applied" : next + "Hz applied");
            } else if (ok) {
                // A rule (power/schedule/battery) overrode the pick.
                pill(label(next) + " saved · " + label(hz) + " applied by rule");
            } else if (Writers.readyName(this) == null) {
                pill(label(next) + " saved · no writer ready");
            } else {
                pill(label(next) + " saved · apply failed");
            }
            new android.os.Handler(android.os.Looper.getMainLooper())
                    .post(this::updateTile);
        });
        updateTile();
    }

    private String label(int hz) { return hz <= 0 ? "Auto" : hz + "Hz"; }

    private String appLabel(String pkg) {
        try {
            return getPackageManager().getApplicationLabel(
                    getPackageManager().getApplicationInfo(pkg, 0)).toString();
        } catch (Exception e) { return pkg; }
    }

    private void updateTile() {
        Tile tile = getQsTile();
        if (tile == null) return;
        try {
            String pkg = foregroundPkg();
            tile.setLabel("MiraHz");
            tile.setIcon(Icon.createWithResource(this, R.drawable.dr_ic_bolt));
            if (pkg.isEmpty()) {
                tile.setState(Tile.STATE_INACTIVE);
                tile.setSubtitle(Prefs.serviceOn(this) ? "Active · Auto" : "Service off");
            } else {
                int hz = Prefs.rateForApp(this, pkg);
                tile.setState(hz > 0 && Prefs.serviceOn(this)
                        ? Tile.STATE_ACTIVE : Tile.STATE_INACTIVE);
                tile.setSubtitle(appLabel(pkg) + " · " + label(hz)
                        + (Prefs.serviceOn(this) ? "" : " · Service off"));
            }
            tile.updateTile();
        } catch (Exception e) {
            EventLog.logThrottled(this, "W", "Tile",
                    "Tile update failed " + e.getClass().getSimpleName() + " " + e.getMessage(),
                    "tile-update-fail", 60_000L);
        }
    }

    private void pill(String msg) {
        try {
            UiKit.pill(this, msg);
        } catch (Exception e) {
            EventLog.log(this, "W", "Tile",
                    "Pill failed " + e.getClass().getSimpleName() + " " + e.getMessage());
            try { Toast.makeText(this, msg, Toast.LENGTH_SHORT).show(); }
            catch (Exception ignored) {}
        }
    }
}
