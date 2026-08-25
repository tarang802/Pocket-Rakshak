import 'package:flutter_test/flutter_test.dart';
import 'package:pocketrakshak/services/trust_score/anomaly_detector.dart';
import 'package:pocketrakshak/services/trust_score/behavioral_sensor_service.dart';

void main() {
  group('AnomalyDetector', () {
    test('score() throws StateError if no baseline has been built yet', () {
      final detector = AnomalyDetector();
      final sample = BehavioralSample(
        swipeVelocity: 1.0,
        touchPressure: 1.0,
        gripTilt: 1.0,
        timestamp: DateTime(2026, 1, 1),
      );

      expect(() => detector.score(sample), throwsStateError);
    });

    // TODO(event): once buildBaseline()/score() are implemented, add real
    // cases here:
    //  - a sample equal to the baseline mean scores near 100
    //  - a sample several std-devs off scores low / isAnomalous == true
    //  - zero-variance baseline doesn't divide by zero
  });
}
