# Find My Kids

[![Public release audit](https://github.com/awanafnan17/Find-My-Kids/actions/workflows/public-release-audit.yml/badge.svg)](https://github.com/awanafnan17/Find-My-Kids/actions/workflows/public-release-audit.yml)

Find My Kids is a documented Android compatibility-engineering study. I reverse engineered a packaged mobile application at the Smali and resource level, mapped its runtime and interface assumptions, and developed a Wear OS round-screen prototype targeted at Galaxy Watch 8 class hardware.

The work involved full-package static analysis, iterative APK rebuilding, manifest adaptation, small-screen density experiments, map interaction changes, round-display layout corrections, emulator diagnostics, signing, and repeated runtime validation.

> Status: research prototype. A v38 build rendered the map interface on a round Wear OS emulator. A later v39 build recorded an application-not-responding state. Physical Galaxy Watch 8 validation is not present in the archive, so this repository does not claim complete or production-ready compatibility.

## Why this repository is documentation-only

The private engineering archive contains the original third-party APK, complete decompiled application code, signing keystores, and rebuilt APKs. Those materials are intentionally excluded from this public repository.

This release preserves the engineering case study and validation evidence without redistributing proprietary code, application binaries, credentials, or signing material.

## Problem I worked on

The original Android application was designed around phone-sized displays and phone interaction patterns. Running it on a round Wear OS surface exposed several classes of failure:

- Phone-scale density and text sizing.
- Controls positioned outside the safe circular area.
- Map interactions that were disabled or difficult to reach.
- Layouts that assumed a rectangular viewport.
- Mobile-only manifest and component assumptions.
- Runtime instability during later rebuild iterations.

## Engineering approach

```mermaid
flowchart LR
    APK[Authorized APK copy] --> Static[Package and resource analysis]
    Static --> Diff[Baseline and modified tree comparison]
    Diff --> Manifest[Manifest adaptation]
    Diff --> Layout[Round-screen layout changes]
    Diff --> Map[Map gesture and control changes]
    Diff --> Density[Small-screen density experiment]
    Manifest --> Rebuild[APK rebuild and alignment]
    Layout --> Rebuild
    Map --> Rebuild
    Density --> Rebuild
    Rebuild --> Emulator[Round Wear OS emulator]
    Emulator --> Evidence[Visual and runtime evidence]
    Evidence --> Iterate[Iterative correction]
    Iterate --> Diff
```

## Verified changes in the private workspace

The source audit compared the baseline decompiled tree with the modified Wear OS tree and verified these change areas:

- Watch hardware and standalone wearable manifest declarations.
- Foreground-service declarations needed by newer Android behavior.
- Small-screen density handling for sub-500-pixel displays.
- Map scroll, zoom, tilt, and on-screen zoom controls.
- Map padding for a circular safe area.
- A custom map zoom-control view added to the modified package.
- Round-screen height and constraint adjustments for the child-information panel.
- Repeated unsigned, aligned, and signed build iterations through v39.

See [the technical case study](docs/TECHNICAL_CASE_STUDY.md) and [the change matrix](docs/CHANGE_MATRIX.md).

## Evidence

### Round-screen map render, v38

![Round Wear OS map render](docs/evidence/round-screen-map-v38.png)

This capture verifies that the map surface rendered inside a round Wear OS viewport.

### Round-screen zoom controls, v38

![Round Wear OS map controls](docs/evidence/round-screen-controls-v38.png)

This capture verifies that zoom controls were enabled and positioned on the round display. It also shows remaining clipping near the lower content region, which is why the work is described as a prototype.

### Recorded v39 blocker

![v39 application not responding state](docs/evidence/v39-anr.png)

The later v39 evidence records an application-not-responding state. Preserving this result is important because it separates demonstrated progress from unsupported claims of full compatibility.

## What this project demonstrates

- Android package anatomy and APKTool workflows.
- Smali-level analysis and targeted modification.
- Manifest, resource, and layout forensics.
- Phone-to-watch interface adaptation.
- Round-display safe-area reasoning.
- Google Maps UI configuration inside a constrained viewport.
- Iterative rebuild, alignment, signing, installation, and log analysis.
- Evidence-based debugging instead of relying on a successful compile alone.
- Careful public-release boundaries around proprietary code and secrets.

## Reproducing the research method

This repository does not include the original application or patched package. To apply the same method to software you own or are authorized to analyze:

1. Preserve a cryptographic hash of the original package.
2. Work from a legally obtained copy in an isolated environment.
3. Decompile a baseline and keep it unchanged.
4. Create a separate working tree for modifications.
5. Record every changed manifest, Smali, and resource file.
6. Rebuild with non-production signing material.
7. Test on a disposable emulator before physical hardware.
8. Capture screenshots, logs, and failure states for each iteration.
9. Never publish third-party source, APKs, tokens, or signing keys.

## Public release boundary

Included:

- Technical case study.
- Change matrix derived from the private source comparison.
- Selected emulator screenshots used as validation evidence.
- Public-release audit that rejects APKs, decompiled Smali, and signing files.

Excluded:

- Original and rebuilt APKs.
- Decompiled application code and bundled assets.
- Debug and release keystores.
- Signing passwords and certificates.
- Device logs containing local environment details.
- Third-party application secrets or API configuration.

## Author

Compatibility research and Wear OS adaptation work by [Afnan Mehmood Awan](https://github.com/awanafnan17).

This project is an independent compatibility study. It is not an official distribution of the original application and is not affiliated with its publisher.

