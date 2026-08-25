import 'package:flutter/material.dart';

/// Guardian 3 UI — the opt-in "Protect this call" flow. See
/// lib/services/call_guard/call_guard_service.dart for the flow this
/// screen drives, and docs/ARCHITECTURE.md for why this is opt-in and
/// speakerphone-based rather than always-on.
class CallGuardScreen extends StatelessWidget {
  const CallGuardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Call Guard')),
      body: const Center(
        // TODO(event): "Protect this call" toggle -> CallGuardService,
        // live transcript + alert banner UI matching the pitch-deck mockup.
        child: Text('Protect-this-call flow — build during event window'),
      ),
    );
  }
}
