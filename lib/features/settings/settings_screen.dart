import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: const [
          // TODO(event): baseline reset ("Re-learn my behavior"), Call
          // Guard permission status, AI-layer connectivity indicator (see
          // ClaudeService.isConfigured) for the local-fallback story.
          ListTile(title: Text('Reset behavioral baseline')),
          ListTile(title: Text('Call Guard permissions')),
          ListTile(title: Text('AI layer status')),
        ],
      ),
    );
  }
}
