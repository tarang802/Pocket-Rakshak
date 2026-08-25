import 'dart:async';

/// Streams raw behavioral signals (swipe velocity, touch pressure, grip/tilt)
/// from `sensors_plus` + gesture detectors. Feeds both baseline-building and
/// live anomaly scoring in anomaly_detector.dart.
abstract class BehavioralSensorService {
  Stream<BehavioralSample> get sampleStream;

  Future<void> start();
  Future<void> stop();
}

class BehavioralSample {
  final double swipeVelocity;
  final double touchPressure;
  final double gripTilt;
  final DateTime timestamp;

  const BehavioralSample({
    required this.swipeVelocity,
    required this.touchPressure,
    required this.gripTilt,
    required this.timestamp,
  });
}

class BehavioralSensorServiceImpl implements BehavioralSensorService {
  final _controller = StreamController<BehavioralSample>.broadcast();

  @override
  Stream<BehavioralSample> get sampleStream => _controller.stream;

  @override
  Future<void> start() async {
    // TODO(event): subscribe to sensors_plus accelerometer/gyroscope streams
    // and a GestureDetector-driven touch/swipe capture, merge into
    // BehavioralSample events on _controller.
    throw UnimplementedError('BehavioralSensorService.start — build during event window');
  }

  @override
  Future<void> stop() async {
    await _controller.close();
  }
}
