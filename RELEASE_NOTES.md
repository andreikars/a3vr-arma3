# A3VR Hybrid 1.1.1-test

Side-by-side stereo becomes usable on the Quest: sharper, brighter and with
both eyes seeing the same HUD, and the tracked gloves become visible at all.

## Highlights

- **Hands are visible now.** The glove palm basis used to answer empty on
  every engine (`palm=[]` in the RPT) because it was read from the collision
  Geometry LOD only, so both gloves stayed hidden forever. The lookup now
  probes the resolution LODs 0-6 where `selectionNames` reports the
  lefthand*/righthand* chains, then Memory/Geometry, then the default form;
  a live unit (rig or player) is the fallback when the simple object still
  answers nothing. The per-glove RPT line ends with `basis=<source>` and a
  missing basis is logged explicitly.
- **Sharper stereo.** The per-eye RTT textures are 1536x1536 by default
  (was a fixed 1024x1024); `A3VRHybrid_stereoResolution` tunes this live
  (512-4096). The `Stereo` graphics preset now renders 2560x1280 inside the
  1920x960 window and `StereoUltra` renders 3840x1920, both with pipQuality 4
  - the capture publishes the full render resolution, so each OpenXR eye gets
  the whole supersampled half.
- **Brighter stereo.** While the two RTT controls cover the frame, a
  ColorCorrection post-process above the UI multiplies their content by
  `A3VRHybrid_stereoBrightness` (default 1.35, range 1.0-2.0, live-tunable);
  it is disabled in menus, which keep the native look.
- **Same HUD in both eyes.** Squad markers, task markers and the barrel
  reticle are drawn twice in stereo, shifted into the other frame half
  (`A3VRHybrid_settingStereoDupHud`, default on; angular shift tuned by
  `A3VRHybrid_stereoHalfTan`).
- **Legacy-install launch helpers.** `START_A3VR_LEGACY.cmd` runs side-by-side
  stereo on the 2.12 install at `D:\Arma 3\Arma 3`,
  `START_A3VR_LEGACY_MONO.cmd` is the comfort-mono fallback;
  `launch-a3vr.ps1 -StereoPreset Standard|Ultra` picks the stereo preset.

## Compatibility notes

- No native changes: DLL and runtime EXE are byte-identical to 1.1.0; only the
  PBO, the launch scripts and the docs changed.
- The RTT brightness lift also multiplies the gameplay HUD; set
  `A3VRHybrid_stereoBrightness = 1.0` to turn it off.

---

# A3VR Hybrid 1.1.0

This release decouples head and hand aim in the controller-absolute VR proxy,
adds tracked gloves for both controllers and moves the reticle from the view
to the barrel. Native motion, vehicles, menus and cinematics are unchanged.

## Highlights

- **Independent head and hands.** The weapon follows the configured
  controller's aim pose, the camera follows the head, and the hidden body
  follows the configured movement reference (head or smooth-turn yaw) instead
  of turning toward the weapon when the stick is released.
- **Rotation-invariant proxy base.** Camera, weapon and gloves are re-based on
  the body's ground position at live eye height, so body turns no longer drag
  the camera or the weapon.
- **Barrel reticle.** A ray from the projectile spawn point ends at the first
  solid `GEOM`/`FIRE` hit; the reticle is drawn there at a constant angular
  size. Toggle: *Weapon reticle* (default on).
- **Tracked gloves.** Two rigid cutouts of the avatar's own uniform model follow
  the OpenXR grip poses of both controllers, carry the live textures and move
  with the weapon through recoil. Toggle: *Tracked hands* (default on).
- **Support hand snap.** The support glove latches onto the underbarrel mount
  or 58 % of the barrel length (beside the grip for pistols) with 10 cm / 18 cm
  hysteresis. Toggle: *Support hand* (default *Foregrip snap*).
- **OpenXR grip poses.** `grip/pose` is bound for Oculus Touch, Valve Index,
  HTC Vive, WMR, PICO Neo 3 / PICO 4 / PICO Ultra, Vive Cosmos and Focus 3
  profiles. `khr/simple-controller` and PICO G3 have no grip pose and fall back
  to the aim pose. The tracking sample gains element 11, `[gripLeft, gripRight]`.
- Settings panel extended to 14 rows; the new settings persist in the profile.
- `scripts/build.ps1` accepts `-Generator` for Visual Studio installations newer
  than 2022.

## Compatibility notes

- Comfort mono is the default presentation of the start helpers: the complete
  game frame on one virtual screen, identical for both eyes, with a reversible
  16:9 graphics profile. Side-by-side stereo (two render-to-texture cameras,
  2:1 profile) is opt-in through `launch-a3vr.ps1 -Stereo` or
  `START_A3VR_STEREO_LAUNCHER.cmd`; its gameplay image is darker and softer on
  Arma 3 2.12 and its per-eye views do not fuse for every player.
- `set-a3vr-profile.ps1` also accepts an undistorted FOV pair whose half-angle
  tangents match the capture aspect (for example 1.03 / 1.576896 for 16:9).
- The shared-memory version between `A3VRRuntime_v31.exe` and
  `A3VRHybridCore_x64.dll` changed (14 -> 15). Always replace both binaries
  together with the PBO.
- `proxyResolveTracking` now reads the controller aim pose directly instead of
  the native solver output, so the `grip_*` calibration keys in
  `a3vr-motion.ini` no longer affect the VR proxy weapon (they still feed the
  native motion servo).
- Arma 3 2.12 is supported. Its parser rejects three constructs that newer
  engines accept, so the addon uses the binary form of `createVehicleLocal`,
  compiles `setAngularVelocity` and `throwables` from strings only on engines
  newer than 2.12 (a 2.12 casing keeps its ejection orientation and grenade
  muzzles come from the magazines), and probes once which
  `selectionPosition` LOD argument and which `setDamage` form the engine
  answers to. The RPT lines `[A3VR] selectionPosition memory LOD argument` and
  `[A3VR] setDamage instigator form` record the result.

## Validation recorded for this release

- x64 Release build (Visual Studio 18 2026, CMake 4.5.2) and the automated
  native tests, including a new check that the complete 12-element tracking
  sample survives the extension output buffer.
- Bracket/string balance check over every changed SQF file.
- Arma 3 2.22 loaded the packaged PBO and compiled every function at startup
  without script errors (headless launch, no headset).
- Arma 3 2.12.150301 loads the extension DLL, starts the runtime and captures
  the D3D11 backbuffer (headless launch, no headset). In a mission on 2.12 the
  proxy activates, the tracked gloves are built from the uniform model and the
  RPT shows no script errors; the side-by-side stereo image is darker and
  softer there than on 2.22, which is why comfort mono is the default.

## Important limitations

- Automated tests validate native code and syntax; they do not prove headset
  comfort, glove placement or reticle behaviour on a live OpenXR runtime.
- Gloves are rigid bind-pose cutouts: open hand, no fingers closing, no arms.
  Models without `lefthand*` / `righthand*` selections get no gloves (see the
  `[A3VR][Hands]` RPT lines).
- The reticle is a straight ray without bullet drop or zeroing.
- Native motion keeps Arma's own view/weapon/reticle coupling.
- A3VR remains an experimental bridge over Arma's rendered output, not a native
  engine VR renderer. PiP must remain enabled for stereo.
- BattlEye, protected multiplayer, Authenticode signing, and PBO signatures are
  not supported in this release.

See `README.md` and `docs/OPENXR_COMPATIBILITY.md` for installation,
controller bindings, tuning variables, test scope, troubleshooting, and known
limitations.
