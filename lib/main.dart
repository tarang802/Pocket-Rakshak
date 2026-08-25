import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Loads CLAUDE_API_KEY etc. from .env at runtime — never hardcoded.
  // See .env.example. Missing .env is non-fatal in debug so the app still
  // boots for teammates who haven't set up a key yet (AI features degrade
  // gracefully — see docs/ARCHITECTURE.md "local fallback mode").
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // TODO(event): surface a non-blocking "AI features unavailable" banner
    // instead of silently swallowing this.
  }

  runApp(const PocketRakshakApp());
}
