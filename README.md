# PocketRakshak

**Your phone's AI guardian against UPI and call fraud.**

Built by **Team REDS** — Tarang Gupta, Pushkar Kaura, Manonman Rout — for the iQOO Hackathon 2026, Bengaluru City Battle.

## What this is

PocketRakshak is a phone-first Flutter app with three on-device "guardians":

1. **QR Guard** — decodes payment QR codes on-device and cross-checks the VPA/merchant identity before you pay, catching tampering and duplicate/overlapping codes.
2. **Trust Score** — a continuous behavioral-biometric check (swipe velocity, touch pressure, grip/tilt) that flags when the phone is likely not in the owner's hands.
3. **Call Guard** — opt-in, speakerphone-based scam-call detection: on-device speech-to-text plus a hybrid rule-based (RBI/CERT-In advisory keywords) and LLM classification layer.

Everything runs locally on-device first. The only thing that ever leaves the phone is a short line of classification text sent to the Claude API — never raw audio, video, or sensor data.

See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full pipeline and [`docs/RUBRIC_MAPPING.md`](docs/RUBRIC_MAPPING.md) for how each module maps to the official scoring rubric.

## Status

This repository is a **pre-event scaffold**, not a finished submission. Folder structure, interfaces, data models, CI, and docs were planned ahead of time; the feature logic inside each service is written live during the event window, in line with the hackathon's "original work" rule. Files that are placeholders are marked `// TODO(event):`.

## Getting started

```bash
git clone <this-repo>
cd pocketrakshak
flutter create .          # generates android/ and ios/ platform folders
flutter pub get
cp .env.example .env      # fill in your own Claude API key locally — never commit it
flutter run
```

Requires Flutter 3.22+ and a device/emulator with Android SDK 24+.

## Project structure

```
lib/
  core/          app-wide constants, theme, small utilities
  models/        plain data classes shared across services
  services/      the three guardians + AI + secure storage, one folder each
  features/      screens, one folder per guardian + home + settings
  widgets/       shared UI components
test/            unit + widget tests, mirrors lib/ structure
docs/            architecture + rubric mapping write-ups
```

## Team REDS — module ownership

| Guardian | Owner |
|---|---|
| QR Guard | Pushkar Kaura |
| Trust Score | Manonman Rout |
| Call Guard + AI layer | Tarang Gupta |

## Tech stack

Flutter/Dart · Google ML Kit (on-device CV + text recognition) · Snapdragon NPU · `sensors_plus` · Claude API · `flutter_secure_storage` · iQOO Office Kit (phone↔laptop bridge)

## License

MIT — see [`LICENSE`](LICENSE).
