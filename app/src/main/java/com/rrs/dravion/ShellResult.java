package com.rrs.dravion;

/** Exact port of Kotlin Core.kt ShellResult data class. */
public final class ShellResult {
    public final int rc;
    public final String out;
    public final String err;

    public ShellResult(int rc, String out, String err) {
        this.rc = rc;
        this.out = out;
        this.err = err;
    }
}
