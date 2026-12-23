# Fix39 — Frosted Glass UI (switchable), version 0.8.0

Implements Kimi's "Frosted Glass UI" design natively as an opt-in style.
Appearance → **Frosted Glass UI** switch (`dr_frosted`, default **OFF** =
Classic Thor-style v0.7.1; Kimi's mock defaulted on, safe default off chosen
so existing installs keep their UI until opt-in). Subtitle shows
"Whole app · translucent glass surfaces" / "Classic · enable frosted
interface". Toggling writes the pref and dismisses+recreates like
theme/accent/AMOLED/Dynamic.

## Design translation: simulated glass, no real blur

No RenderEffect/backdrop blur anywhere: blur on scrolling grids costs GPU
per frame, risks jank/freeze (Fix35 lesson), and RenderEffect needs API 31+
(minSdk 30). Instead:

- `ThemeOverlay.Dravion.Frosted` (values + values-night) applied **last** in
  `DravionUi.applyOverlays` (after Dynamic → AMOLED → Accent), overriding
  only surface attrs: `drCard` 75% white (light) / 60% #232A1D (dark),
  `drCardInner`, `drDock` 80%/70%, `drOutline`, `colorSurface`, and
  `android:colorBackground` transparent so the ambient window background
  shows through root layouts. Primary/container/sage stay accent-driven
  (presets/custom/Dynamic unchanged).
- New attrs `drGlassStroke`/`drGlassHi`, transparent in classic light **and**
  night themes (audit catch: night theme needed explicit defaults or the
  stroke could resolve black in classic dark), white-alpha in frosted.
- Card/tile/dock/search/segment-track/sheet/dialog drawables are now
  layer-lists: translucent solid + 1dp hairline stroke + 1dp inner
  highlight stroke. Classic mode renders identically to v0.7.1 (transparent
  strokes, opaque solids). Percent-sized highlight band was rejected after
  aapt rejected `%`/`%p` layer sizes in this toolchain.
- Ambient background `dr_ambient.xml`: static radial-gradient blobs
  (accent, yellow, accent) over base bg, set as window background in
  `DravionUi.applyAmbient` (onContent, isolated try/catch). Blob layers are
  tinted with `DravionAccent.primary()` so custom/dynamic/preset accents
  recolor them on recreate; base layer forced black when AMOLED active.
  No animation (Kimi blobs drift; static = zero per-frame cost).
- Selected chips/dock pill/AUTO pills/Granted buttons keep solid accent.
- Glass intensity slider: **skipped** — switch is the requirement; alpha
  levels would need extra overlay variants/pref/signature surface for
  marginal gain. Can add later if wanted.

## Responsive

- App grid columns: density base (3/4/5) unchanged ≤480dp width; +1 column
  per extra 110dp, cap 12 (`gridColumns`, guards 0/undefined width).
- Categories grid: `dr_category_columns` integer 2 / 3 (sw600dp) / 4
  (sw900dp).
- Settings/Permissions/Appearance content side padding via
  `dr_content_pad` dimen 20dp / 72dp (sw600) / 180dp (sw900) — centered
  column on wide screens, phone portrait unchanged.
- Dock capped at 560dp centered when screenWidthDp > 600
  (`applyResponsive`, phone untouched). Dock labels already ellipsize;
  settings rows are wrap_content heights (fixed heights are icon circles
  only), so font scale 1.3x does not clip text rows.

## Pre-build bug audit (done before building APK)

- Checker: 0 issues on edited smali before build; 0 on all Dravion* and
  re-decoded shipped APK after.
- Resource refs: all new ids/strings/integer/dimen/drawable resolve;
  `dr_ic_palette` exists. **Caught & fixed:** initial script overwrote
  existing `res/values/integers.xml` and `values-sw600dp/integers.xml`
  (build failed on missing mtrl integers) — restored and appended instead.
- Pref migration: missing `dr_frosted` → false, no crash, classic UI.
- Signature includes frosted (ensureFresh recreates on toggle, stable after
  recreate — no loop: signature is pure function of prefs). Palette cache:
  frosted does not change primary/container/sage attrs, and Fix34
  invalidate-on-applyBeforeCreate already drops stale palettes; no key
  change needed.
- Retint walk: `mapColor` matches exact opaque lime-base keys only;
  translucent glass colors pass through unchanged, alpha preserved.
  Retint recurses layer/inset drawables safely.
- Adapter recycling: frosted backgrounds are theme-attr drawables, no
  per-bind state; category icon tint logic untouched.
- Sheets/dialogs: sheet/dialog backgrounds use same glass drawables;
  translucent over dimmed activity. Appearance root bg transparent in
  frosted (sheet surface shows through).
- Insets/header clearance: Fix38 normalisation untouched; ambient is window
  background only, no listeners added, nothing re-posts/requests.
- Contrast (computed, worst-case blob under card): light text CR ≥14.7,
  muted ≥5.0; dark text CR ≥10.4, muted ≥5.6 — all accents incl. pink/
  purple/yellow/teal.
- Perf/memory: one static layer drawable per activity window, no per-bind
  allocation, no blur, no animation.

## Verification

Apktool clean build, zipalign -p check OK, testkey v1+v2+v3 on / v4 off
(--min-sdk-version 21), badging com.rrs.dravion 0.8.0 (2147483647),
sdk 30, target 37. Checker 0 issues source + re-decoded shipped APK.
Not device tested yet.
