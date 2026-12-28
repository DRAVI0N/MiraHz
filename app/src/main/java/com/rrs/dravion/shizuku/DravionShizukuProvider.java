package com.rrs.dravion.shizuku;

import android.util.Log;
import rikka.shizuku.ShizukuProvider;

/**
 * Manifest provider (authorities com.rrs.dravion.shizuku,
 * moe.shizuku.client.V3_SUPPORT=true). Receives the Shizuku binder;
 * all behaviour is the rikka provider's, this subclass only logs.
 */
public class DravionShizukuProvider extends ShizukuProvider {
    @Override
    public boolean onCreate() {
        boolean ok = super.onCreate();
        Log.i("ShizukuShell", "Shizuku provider created ok=" + ok);
        return ok;
    }
}
