import 'package:flutter/material.dart';

/// Guardian 2 UI — the live trust-score gauge (0-100, doughnut chart in the
/// pitch deck via fl_chart here) that supports the "hand the phone to a
/// judge" demo beat. See lib/services/trust_score/anomaly_detector.dart.
class TrustScoreScreen extends StatelessWidget {
  const TrustScoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trust Score')),
      body: const Center(
        // TODO(event): stream AnomalyDetector.score() output into an
        // fl_chart doughnut gauge, matching the "Behavioral Trust — 92"
        // mockup from docs/ and the pitch deck.
        child: Text('Live trust-score gauge — build during event window'),
      ),
    );
  }
}
