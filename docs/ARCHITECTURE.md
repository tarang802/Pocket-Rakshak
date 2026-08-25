# Architecture

## Principle: on-device first, AI used surgically

Every guardian's primary detection logic runs locally on the phone. The Claude API is only ever sent a short line of already-processed text — never raw audio, video, or sensor readings — and only for the language-reasoning step each guardian actually needs it for (classifying a call transcript, phrasing a user-facing alert).

```
Sensors (camera, mic, touch, motion)
        │
        ▼
On-device processing (ML Kit decode, anomaly scoring, on-device STT)
        │
        ▼
Decision Engine (trust score, QR verdict, alert text)
        │
        ├── stays on device → shown to user
        │
        └── short classification text, low-frequency → Claude API → refined verdict
```

## Guardian 1 — QR Guard

1. Camera frame → `google_mlkit_barcode_scanning` decodes any QR code(s) in view, fully on-device.
2. If more than one code is detected overlapping in frame, that's the signature of a sticker pasted over a genuine merchant code — flag before payment, not after.
3. Decoded VPA is cross-checked against the merchant name shown on-screen where available.
4. **Honest scope**: this is identity-consistency checking, not photographic tamper forensics. Full image-forensic sticker detection is a research-grade CV problem, out of reach in 30 hours.

## Guardian 2 — Trust Score

1. `sensors_plus` streams swipe velocity, touch pressure, and grip/tilt while the user interacts normally.
2. The first ~15–20 seconds of a session builds a personal baseline (mean + standard deviation) — no generic pretrained model.
3. Every subsequent interaction is scored via a simple z-score: how many standard deviations does this touch pattern sit from Priya's own baseline.
4. Score crosses a threshold → trust score drops, non-destructive UI action (lock, re-verify) — statistical anomaly detection, explainable in one sentence to a judge.

## Guardian 3 — Call Guard

There is no public Android/iOS API for a third-party app to read the other side of a live phone call. The workaround: the user opts in and puts the call on speaker, and the phone's ordinary microphone — the same permission any voice assistant already has — picks up the audio.

1. On-device speech-to-text transcribes the call in short rolling windows.
2. A rule-based layer checks the transcript against real RBI / CERT-In scam-call advisory keyword patterns — fast, offline, zero API cost.
3. Ambiguous transcripts are passed to the Claude API for a language-reasoning pass and for phrasing the alert shown to the user.
4. Audio is discarded after each check. No passive background listening — detection only runs while the user has explicitly activated it for that call.

## Data that stays vs. leaves the device

| Stays on device | Leaves device (Claude API) |
|---|---|
| Camera frames, raw audio, raw sensor stream | Short classification text only |
| QR decode results, trust-score baseline | Call-transcript snippets flagged as ambiguous |
| Full call transcript | Alert phrasing requests |

## Known limits (stated up front, not discovered by a judge)

- Call Guard requires the user to put the call on speaker — no always-on background call protection, which would need a telephony API that doesn't exist for third-party apps.
- Trust score is a proof-of-concept anomaly detector, not a production-grade fraud model — it's tuned for a live demo, not adversarial robustness.
- QR Guard checks identity consistency, not full photographic tamper forensics.
