import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/app_constants.dart';
import '../../core/utils/result.dart';

/// Thin wrapper around the Claude API. Deliberately narrow: this app only
/// ever sends short, already-processed text (a call-transcript chunk, a
/// request to phrase an alert) — never raw audio, images, or bulk data.
/// See docs/ARCHITECTURE.md for what stays on-device vs. what's sent here.
///
/// The API key is read from .env at runtime (see main.dart) and is never
/// hardcoded — see .env.example for why that matters.
class ClaudeService {
  final http.Client _client;

  ClaudeService({http.Client? client}) : _client = client ?? http.Client();

  String get _apiKey => dotenv.env[AppConstants.claudeApiKeyEnvKey] ?? '';
  String get _model =>
      dotenv.env[AppConstants.claudeModelEnvKey] ?? 'claude-sonnet-5';

  bool get isConfigured => _apiKey.isNotEmpty;

  /// Classifies a (short) call-transcript chunk as scam-likely or not,
  /// returning reasoning text suitable for logging/debugging.
  Future<Result<String>> classifyCallTranscript(String transcriptChunk) async {
    if (!isConfigured) {
      return const Err('Claude API key not configured — local fallback only');
    }
    // TODO(event): POST to the Messages API with a narrow, purpose-built
    // system prompt. Keep the request/response schema small and typed —
    // don't over-fetch. Handle network failure by returning Err and letting
    // ScamClassifier fall back to the rule-based verdict alone.
    throw UnimplementedError('ClaudeService.classifyCallTranscript — build during event window');
  }

  /// Turns a raw internal verdict into a short, calm, user-facing alert
  /// string — this is the one place the app asks the model to write
  /// user-facing copy rather than just classify.
  Future<Result<String>> phraseAlert(String internalVerdict) async {
    if (!isConfigured) {
      return const Err('Claude API key not configured — local fallback only');
    }
    // TODO(event): POST to the Messages API, short prompt, short response.
    throw UnimplementedError('ClaudeService.phraseAlert — build during event window');
  }
}
