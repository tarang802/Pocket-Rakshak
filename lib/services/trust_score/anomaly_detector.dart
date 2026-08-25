import '../../core/constants/app_constants.dart';
import '../../models/trust_score.dart';
import 'behavioral_sensor_service.dart';

/// Statistical anomaly detection, not a trained model — deliberately, so
/// the "how does it decide" answer to a judge is one honest sentence:
/// z-score against a personal baseline built from the user's own
/// interaction. See docs/ARCHITECTURE.md, Guardian 2.
class AnomalyDetector {
  BehavioralBaseline? _baseline;

  BehavioralBaseline? get baseline => _baseline;

  /// Builds a personal baseline from a window of "known good" samples
  /// (the first AppConstants.baselineWindowSeconds of a session).
  BehavioralBaseline buildBaseline(List<BehavioralSample> samples) {
    // TODO(event): compute mean/stdDev per signal from `samples`.
    // Guard against samples.length being too small — fall back to sane
    // defaults rather than dividing by near-zero variance.
    throw UnimplementedError('AnomalyDetector.buildBaseline — build during event window');
  }

  /// Scores a single live sample against the current baseline. Returns a
  /// 0-100 trust score derived from the combined z-score across signals.
  TrustScore score(BehavioralSample sample) {
    if (_baseline == null) {
      throw StateError('No baseline set — call buildBaseline() first');
    }
    // TODO(event): z = (value - mean) / stdDev per signal, combine (e.g.
    // weighted average or max), map to 0-100, compare against
    // AppConstants.anomalyZScoreThreshold.
    throw UnimplementedError('AnomalyDetector.score — build during event window');
  }

  double _zScore(double value, double mean, double stdDev) {
    if (stdDev == 0) return 0;
    return (value - mean).abs() / stdDev;
  }
}
