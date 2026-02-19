# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build & Run Commands

- `flutter pub get` — install dependencies
- `flutter run` — run the app (supports all platforms: Android, iOS, macOS, Linux, Windows, Web)
- `flutter analyze` — run static analysis (uses flutter_lints)
- `flutter test` — run all tests
- `flutter test test/widget_test.dart` — run a single test file

## Project Overview

A Flutter app exploring line-based visual effects using rotation transforms. The app renders grids of small lines that rotate to form patterns — either static digit shapes or interactive cursor-following animations.

## Architecture

Two independent widget modules in `lib/`:

**`line_clock/`** — Renders digits as a 6x4 grid of rotatable line pairs. Each cell contains two short lines rotated to specific angles defined by Unicode box-drawing character mappings (`┏`, `┓`, `┛`, `┗`, `-`, `|`) in `constants.dart`. The `angles` map converts these characters to degree pairs, and `numbers` maps digits 0-9 to 6x4 grids of these characters.

**`magnet_lines/`** — A 12x12 grid of lines that orient toward the mouse cursor. Uses `MouseRegion` for cursor tracking, `ValueNotifier<Offset>` for position state, and `AnimationController` with `CurvedAnimation` for smooth enter/exit transitions. Line rotation is calculated via `atan2` from each grid position to the cursor.

Both modules use `Transform.rotate` on small `Container` widgets to create the visual effect.

**`main.dart`** — Entry point; currently displays `LineClock` in a Material scaffold.

## Conventions

- Formatter setting: `trailing_commas: preserve` (in `analysis_options.yaml`)
- Widgets use `SingleTickerProviderStateMixin` for animations
- `const` constructors on widgets where possible
