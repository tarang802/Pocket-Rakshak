import 'package:flutter/material.dart';

/// Guardian 1 UI — camera preview + live QR decode/flag overlay.
/// See lib/services/qr_guard/qr_guard_service.dart for the detection logic
/// this screen will drive.
class QrScanScreen extends StatelessWidget {
  const QrScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QR Guard')),
      body: const Center(
        // TODO(event): replace with a `camera` preview widget piped through
        // QrGuardService.scanFrame(), plus the "duplicate QR detected" /
        // "verify merchant before paying" overlay from the pitch deck.
        child: Text('Camera preview + QR guard overlay — build during event window'),
      ),
    );
  }
}
