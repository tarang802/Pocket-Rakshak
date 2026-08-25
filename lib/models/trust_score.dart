/// A single trust-score reading. `score` is 0–100, derived from how many
/// standard deviations the current interaction sits from the user's own
/// baseline — see lib/services/trust_score/anomaly_detector.dart.
class TrustScore {
  final int score;
  final DateTime computedAt;
  final double swipeZScore;
  final double touchPressureZScore;
  final double gripTiltZScore;

  const TrustScore({
    required this.score,
    required this.computedAt,
    required this.swipeZScore,
    required this.touchPressureZScore,
    required this.gripTiltZScore,
  });

  bool get isAnomalous => score < 60;
}

/// The per-user statistical baseline trust-score readings are compared
/// against. Built from the first ~15-20 seconds of normal interaction.
class BehavioralBaseline {
  final double meanSwipeVelocity;
  final double stdDevSwipeVelocity;
  final double meanTouchPressure;
  final double stdDevTouchPressure;
  final double meanGripTilt;
  final double stdDevGripTilt;
  final DateTime builtAt;

  const BehavioralBaseline({
    required this.meanSwipeVelocity,
    required this.stdDevSwipeVelocity,
    required this.meanTouchPressure,
    required this.stdDevTouchPressure,
    required this.meanGripTilt,
    required this.stdDevGripTilt,
    required this.builtAt,
  });
}
