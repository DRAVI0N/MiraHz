# Fix101 - Auto detects phone refresh method, version 0.9.51

Base: Fix100 v0.9.50 (engine selector Usage Access / Accessibility only preserved).

## Done when
- Refresh method AUTO deterministically maps by manufacturer/brand on first app open and whenever Auto is selected (mapping is evaluated when the refresh helper initialises; no live rate-changing probe, no settings write during detection).
- OPPO / OnePlus / Realme / OPlus / ColorOS -> FORCED (user-verified: Auto/AOSP did not work, Forced works on his ColorOS phone).
- Samsung -> SAMSUNG implementation (existing secure refresh_rate_mode path).
- Vivo / iQOO -> FORCED (assumption, see below).
- Xiaomi / Redmi / Poco, Motorola, Nothing, Google / Pixel -> AOSP (peak/user/min path).
- Unknown brands -> existing AUTO device detection unchanged (Realme/OxygenOS/OppoRom/Samsung checks in g3/d, generic fallback).
- Explicit AOSP / FORCED (and legacy SAMSUNG) unchanged. Saved preference and backup value stay AUTO; no migration.
- Settings shows the effective method, e.g. Auto (Forced on ColorOS), Auto (Samsung), Auto (AOSP); picker entry is Auto (detects phone). Diagnostics REFRESH METHOD shows e.g. AUTO -> FORCED (brand detection); log records the same.
- Package com.rrs.dravion, versionCode 2147483647, minSdk 30, targetSdk 37, testkey v1+v2+v3, v4 off.

## Also in Fix101
- Settings Display: Home screen row removed (layout row + divider, click binding/listener, search entry; search arrays reindexed 15 -> 14). Appearance, Show refresh rate and overlay rows preserved.
- Appearance vibrations default OFF on first install/first open: dr_haptic_fx reads default false everywhere (hapticsEnabled is the only read; null/error also false). Existing saved choice preserved. Backup without dr_haptic_fx keeps current choice (removed from stale-clear list); backup with it restores it.

- First-install defaults audited: theme System (was Light), AMOLED off, Dynamic colours ON (was off), Animations/effects ON, ripple ON, shadows Glow, animation Medium; vibrations OFF is the exception. All are read defaults only - existing saved choices are preserved and later user selection wins. Appearance switches/segments read through the same helpers (theme/animation/amoled/dynamic/motion/ripple/shadow), so UI and behaviour agree.

## Assumptions (not device-verified except ColorOS)
- Vivo/iQOO (Funtouch/OriginOS) often ignore plain peak/min caps, so the Forced lock (peak=min=1 trick above 65 Hz, peak=rate at/below 65 Hz) is the safer deterministic choice. If a Vivo phone misbehaves, explicit AOSP remains available.
- Xiaomi/Redmi/Poco (MIUI/HyperOS), Motorola, Nothing and Pixel generally honour peak_refresh_rate + user_refresh_rate + min_refresh_rate, which is exactly the existing AOSP implementation; Forced's 1/1 trick is unnecessary there.
- Samsung keeps its dedicated implementation rather than Forced/AOSP.
- Brand strings come only from Build.MANUFACTURER / Build.BRAND (null-safe, trim, Locale.ROOT lowercase, contains). No fingerprint/property probing beyond existing code, no rate write on first open.

## Change
- New DravionRefreshMethod helper with the mapping above.
- h3/d.m(): AUTO ordinal 0 is mapped to AOSP 1 / FORCED 2 / SAMSUNG 3 by brand before implementation selection; unknown stays 0. Explicit values pass through untouched.
- Settings value label, Diagnostics row and REFRESH_SWITCHER log show the effective method.

## Probable bugs checked 1 by 1
1. Manufacturer/brand null - normalized to empty, unknown-brand AUTO path kept.
2. Case/spaces variants (OPPO, OnePlus, " one plus ") - trim + Locale.ROOT lowercase + contains.
3. Explicit AOSP/FORCED/SAMSUNG accidentally remapped - mapping only when ordinal == 0 (AUTO).
4. Saved/backup AUTO rewritten - no preference write in helper; backup code untouched.
5. Unknown brand regression - returns AUTO, existing g3/d detection runs as before.
6. Samsung mapped to wrong implementation - ordinal 3 selects the existing Samsung branch (secure refresh_rate_mode).
7. Settings label stale saved value - saved value preserved in a dedicated register before the entry loop.
8. Diagnostics crash if prefs unavailable - diagnosticsLabel catches Throwable, falls back to AUTO.
9. Register type merges in new/edited smali - dedicated registers, no wide values; checkers on source and re-decoded APK.

## Test
Static/build proof only. Not tested on Dravion's phone, and not tested on Vivo/Samsung/Xiaomi/Motorola/Nothing/Pixel hardware.
Phone test: install over 0.9.50, set Refresh method Auto, check Settings label, Diagnostics REFRESH METHOD, per-app 60/120 apply and restore.
