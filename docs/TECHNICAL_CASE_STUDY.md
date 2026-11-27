# Technical case study

## Objective

The objective was to evaluate whether a phone-oriented Android application could be adapted to a round Wear OS environment, with Galaxy Watch 8 class hardware as the intended target.

The private workspace contains a full decompilation of application version 2.6.46, an untouched mobile-oriented comparison tree, a modified Wear OS tree, multiple intermediate APKs, emulator screenshots, build output, and runtime logs.

## Baseline discovered during the audit

- Package: `org.findmykids.app`
- Original compile SDK: Android 13, API 33
- Analysis level: manifest, resources, assets, native libraries, and Smali across the complete package
- Private archive size: approximately 4.43 GB
- Private archive entries: 186,856
- Decompiled comparison trees: 93,361 and 93,357 entries
- Rebuild history: mobile, Wear OS, unsigned, aligned, and signed variants through v39

The archive also contains signing files. They are private security material and are not part of this public release.

## Change analysis

### 1. Wear OS manifest adaptation

The modified manifest adds watch-oriented declarations that are absent from the mobile comparison tree. These include the watch hardware feature, standalone wearable metadata, and additional foreground-service permissions and types.

This was the first compatibility layer: making the package advertise and request the capabilities expected by a watch-focused runtime.

### 2. Small-screen density experiment

The modified application startup path detects displays narrower than 500 pixels. It then applies a 50 DPI configuration with a density and scaled density of 0.3125.

This was an aggressive compatibility experiment intended to compress phone-scale content into the round viewport. The visual evidence shows that it made more content reachable, but it also introduced tradeoffs. A production port should prefer responsive resources and watch-native layouts over a global density override.

### 3. Map interaction changes

The modified map view enables:

- Scroll gestures.
- Zoom gestures.
- Tilt gestures.
- On-screen zoom controls.

It also adds map padding to move controls away from the clipped circular edge. The comparison tree leaves only rotation configuration in this area.

### 4. Custom zoom control integration

A `MapZoomControls` Smali class exists only in the modified tree. The map layout includes that view and constrains subsequent content beneath it.

This demonstrates a targeted interface addition rather than a package-wide visual rewrite.

### 5. Round-screen layout correction

The modified map layout limits the child-information panel to a 60 DIP maximum height and adjusts map-control constraints. These changes reduce obstruction inside the circular viewport.

The v38 screenshot still shows lower-content clipping. The result is functional progress, not a finished watch-native layout.

## Iterative validation

The workspace records a long rebuild sequence from early Wear OS variants through v39. The evidence includes aligned and unsigned outputs, install signatures, screenshots, and logs.

### Confirmed result

The v38 map screenshot confirms that the map rendered inside a round Wear OS emulator. A separate v38 capture confirms visible zoom controls.

### Confirmed blocker

The v39 screenshots record an application-not-responding state. This means the latest archived iteration cannot be described as stable or fully compatible.

### Separate foreground-service failure

A crash log for a different package, `com.findmykids.watch`, records a target SDK 34 foreground-location-service security exception. Because that package ID differs from the modified parent application, the public case study treats it as evidence from a separate watch prototype rather than attributing it to the v38 map build.

## What I would do next

1. Replace the global density override with `values-round`, `values-small`, and watch-specific dimensions.
2. Remove phone-only activities and SDKs from a clean compatibility layer.
3. Profile application startup to locate the v39 main-thread stall.
4. Verify foreground-service startup against current background-execution rules.
5. Add macrobenchmark coverage for cold start and first map render.
6. Test on a physical Galaxy Watch 8 with a documented OS build, screen size, and memory profile.
7. Record install, launch, interaction, background, and reboot results in a repeatable device matrix.

## Engineering conclusion

The archive demonstrates a broad reverse-engineering effort and a working round-screen map prototype. It does not demonstrate a production-ready Galaxy Watch 8 release. The strongest defensible achievement is the method: full-package analysis, targeted Smali and resource changes, repeated rebuilds, and evidence-driven iteration across both successes and failures.

