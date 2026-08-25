import '../../models/call_alert.dart';
import '../ai/claude_service.dart';

/// Hybrid classifier: a fast, free, offline rule-based pass against real
/// RBI / CERT-In scam-call advisory keyword patterns, escalating only
/// ambiguous transcripts to the Claude API. See docs/ARCHITECTURE.md,
/// Guardian 3 — this split is the reason Call Guard stays cheap and fast
/// for the common case.
class ScamClassifier {
  final ClaudeService _claudeService;

  ScamClassifier(this._claudeService);

  // TODO(event): populate from real RBI/CERT-In advisories — do not
  // fabricate this list, source it from actual published advisories.
  static const List<String> _knownScamPhrases = [
    'your kyc will expire',
    'share the otp',
    'block your account',
    'refund process',
  ];

  Future<CallAlert?> classify(String transcriptChunk) async {
    final matched = _matchKnownPhrases(transcriptChunk);
    if (matched.isNotEmpty) {
      // TODO(event): if matched is a strong/unambiguous hit, return a
      // CallAlert immediately without calling the AI layer at all — keep
      // the AI call reserved for genuinely ambiguous transcripts.
    }

    // TODO(event): for ambiguous chunks, call _claudeService.classifyCallTranscript
    // and merge its verdict with the rule-based signal.
    throw UnimplementedError('ScamClassifier.classify — build during event window');
  }

  List<String> _matchKnownPhrases(String transcriptChunk) {
    final lower = transcriptChunk.toLowerCase();
    return _knownScamPhrases.where(lower.contains).toList();
  }
}
