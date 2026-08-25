# Contributing (Team REDS internal)

Three of us, three guardians, one app. Rough split to avoid stepping on each other during the 30-hour build window:

- **Pushkar Kaura** — `lib/services/qr_guard/`, `lib/features/qr_scan/` — QR decode, VPA/merchant cross-check, duplicate-code detection.
- **Manonman Rout** — `lib/services/trust_score/`, `lib/features/trust_score/` — sensor capture, baseline building, anomaly scoring.
- **Tarang Gupta** — `lib/services/call_guard/`, `lib/services/ai/`, `lib/features/call_guard/` — speech-to-text, rule-based keyword layer, Claude API integration.

Shared: `lib/core/`, `lib/models/`, `lib/widgets/`, `lib/features/home/` — touch these together or flag in the team chat before editing.

## Workflow

1. Branch off `main`: `feature/<guardian>-<short-description>`.
2. Keep commits small and scoped to one guardian where possible — it makes the "built during the event window" story easy to show a judge if asked.
3. Run `flutter analyze` and `flutter test` before pushing. CI will catch it anyway, but faster locally.
4. Open a PR into `main`, one quick review from a teammate before merging — even a thumbs-up in chat counts, we don't have time for ceremony.
5. Merge to `main` before each judging checkpoint (Round 1 evening, Round 2 morning) so the deployed/demo build is never behind.

## Commit messages

Short, present tense, scoped: `qr_guard: add VPA cross-check against merchant registry`. No need for conventional-commits ceremony, just be clear.
