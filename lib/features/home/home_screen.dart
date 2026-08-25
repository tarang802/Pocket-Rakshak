import 'package:flutter/material.dart';

import '../../widgets/guardian_status_card.dart';
import '../call_guard/call_guard_screen.dart';
import '../qr_scan/qr_scan_screen.dart';
import '../settings/settings_screen.dart';
import '../trust_score/trust_score_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PocketRakshak'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // TODO(event): wire real status (active/attention/off) from each
          // guardian's service state instead of the placeholder `active`
          // values below.
          GuardianStatusCard(
            title: 'QR Guard',
            subtitle: 'Scans payment QR codes before you pay',
            status: GuardianStatus.active,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const QrScanScreen()),
            ),
          ),
          const SizedBox(height: 12),
          GuardianStatusCard(
            title: 'Trust Score',
            subtitle: 'Verifies it\'s really you, continuously',
            status: GuardianStatus.active,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const TrustScoreScreen()),
            ),
          ),
          const SizedBox(height: 12),
          GuardianStatusCard(
            title: 'Call Guard',
            subtitle: 'Opt-in scam-call detection over speaker',
            status: GuardianStatus.off,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CallGuardScreen()),
            ),
          ),
        ],
      ),
    );
  }
}
