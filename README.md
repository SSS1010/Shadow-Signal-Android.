# Shadow Signal — Android

A first-person 3D horror exploration game for Android, built with Godot 4.7.2 Stable.

## Current prototype

- Godot 4.7.2 project structure.
- Lightweight 3D test environment.
- First-person player movement.
- Mobile touch movement and swipe-to-look controls.
- Toggleable flashlight.
- Compatibility renderer selected as a conservative baseline for Android devices.

## Performance approach

- GDScript (no .NET runtime requirement).
- Compatibility renderer for broad mobile GPU support.
- Realtime flashlight shadows disabled in the starter scene.
- Simple collision and low-cost geometry in the prototype.

## Open the project

1. Install Godot 4.7.2 Standard.
2. Import this repository folder using the Godot Project Manager.
3. Open the project.godot file and run the main scene.

## Controls

- Desktop: WASD to move, mouse to look, Esc to release the mouse.
- Android: drag on the left side to move, drag on the right side to look, tap LIGHT to toggle the flashlight.

## Status

This is an early playable foundation, not a finished game. Android export presets, audio, objectives, save system, and final art assets are still to be added.

## Engine

Godot 4.7.2 Stable — official release archive: https://godotengine.org/download/archive/


## Device target and quality

- Baseline target: Samsung Galaxy A05-class entry-level Android hardware.
- Compatibility renderer, 30 FPS cap, and no real-time scene/flashlight shadows in the low preset.
- The A05 target is a design goal; performance must still be measured on a physical device.

## Update checking

The game checks the repository latest GitHub Release and reveals an UPDATE button when its tag is newer than the built-in version. The button opens the release page; Android asks the user to approve installation. Updates must keep the same Android application ID and signing certificate and increase `version/code`, otherwise Android will reject an in-place update. A persistent release signing key and published releases are required before this is a complete APK updater.

## Candidate model sources

See `ASSET_SOURCES.md` for free model packs and their licenses. Imported model files are not bundled yet.
