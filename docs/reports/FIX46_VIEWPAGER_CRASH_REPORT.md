# Fix46 - ViewPager NoSuchMethodError launch crash fix, version 0.8.7

## Crash (v0.8.6, user device)

```
java.lang.NoSuchMethodError: No virtual method setCurrentItem(IZ)V in class
Landroidx/viewpager/widget/ViewPager;
    at com.rrs.dravion.views.TabActivity.onCreate(:35)
```

## ViewPager API evidence

The bundled (obfuscated) `androidx/viewpager/widget/ViewPager.smali` defines
exactly one `setCurrentItem` overload:

- `setCurrentItem(I)V` — public. Body: `w(item, !R, false, 0)` where `R` is
  `mFirstLayout`, i.e. upstream `setCurrentItemInternal(item,
  smoothScroll = !mFirstLayout, always = false, velocity = 0)`. So it is
  instant before first layout but **smooth-scrolls afterwards**.
- There is **no** `setCurrentItem(IZ)V` in the bundled library (this build's
  ViewPager predates / strips that overload; upstream added it in
  viewpager 1.0.0 as a public API, but it is absent here).
- `w(IZZI)V` is public in the bundled class and is the obfuscated
  `setCurrentItemInternal(item, smoothScroll, always, velocity)`.
  `w(item, false, false, 0)` switches instantly; same-item is a no-op
  early return, which is fine for dock navigation.
- Constructors: only `<init>(Context, AttributeSet)` is defined; there is
  no `<init>(Context)`.

Fix45 introduced the direct `setCurrentItem(IZ)` call in
`TabActivity.onCreate` (initial page), hence the launch crash. Worse,
`DravionMainUi.setPage` looked up `setCurrentItem(int, boolean)`
reflectively and silently fell back to `setCurrentItem(int)` on
`NoSuchMethodException` — so tab switches smooth-scrolled all along,
which is part of why the user still saw ghosting after Fix43/45.

## Fix

- `TabActivity.onCreate`: `setCurrentItem(IZ)` -> `setCurrentItem(I)`
  (initial item 0, before first layout, so instant).
- `DravionMainUi.setPage`: reflective lookup replaced with a direct
  `check-cast` to `ViewPager` + `w(page, false, false, 0)` inside the
  existing try/catchall (log on failure). Instant switch at every
  Animation Intensity; dock-only navigation, no-swipe pager and
  transformer/entrance removals from Fix45 unchanged.
- Latent bug found by the new audit: `DravionNoSwipePager(Context)`
  called the non-existent `ViewPager.<init>(Context)`; now delegates to
  `<init>(Context, null)`. (Layout inflation uses the AttributeSet
  constructor, so this had not crashed yet.)
- Latent bug found by the new audit: dead `DravionSettingsFragment`
  called `Lw0/f;->getActivity()...`, which the obfuscated Fragment does
  not define; now calls `j()Landroid/content/Context;` (getContext).

## Invoke-target audit (new tool)

`tools/invoke_target_check.py` indexes all 2,258 bundled classes (all
smali roots, superclass + interface chains) and checks every `invoke-*`
in `com/rrs/dravion/**` (90 files) whose target class is bundled: the
method name+signature must resolve in the bundled hierarchy, or be a
vetted framework-inherited method (allowlist in the script, e.g.
`checkPermission`, `onOptionsItemSelected` inherited from Activity).
Framework targets (android/*, java/*) are counted and skipped.

- fix45/source: 3,584 invokes, **3 missing** — exactly
  `setCurrentItem(IZ)` (the crash), `ViewPager.<init>(Context)`, and
  `Fragment.getActivity()` (the two latent bugs above).
- fix46/source: 3,573 invokes, **0 missing**
  (1,449 bundled-resolved, 34 framework-inherited, 2,090 framework-target).
- Re-decoded shipped APK: 0 missing (see build log).
- Remaining reflective `getMethod` uses in Dravion code are all inside
  try/catch with fallbacks (engine/diag/settings helpers).

## Smali verifier checker

- Edited files + all `com/rrs/dravion/ui` + TabActivity: 55 files,
  383 methods, **0 issues**.
- Full `com/rrs/dravion` tree: same 14 pre-existing false positives in
  CategoryDetailActivity/TutorialActivity as fix45 (invoke-direct/range
  constructor not modelled; classes load on device).
- Regression: still reports exactly the 2 Fix43 crash sites in
  `DravionUi.applyBackTransition` / `gridColumns`.

## Files changed vs fix45

`TabActivity.smali`, `DravionMainUi.smali` (setPage),
`DravionNoSwipePager.smali`, `DravionSettingsFragment.smali`,
`apktool.yml`/`apktool.json` (0.8.6 -> 0.8.7), this report, CHANGELOG.
New tool: `tools/invoke_target_check.py` (outside source zip).
All Fix45 transition fixes retained.

## Device test

Install over v0.8.6: launch (must not crash); tab switches both
directions instant, no ghost titles/double dock pill; try swiping pages
(does nothing); Appearance/rate-picker sheets open/blur/dismiss; grid
scroll; classic + frosted spot-check.
