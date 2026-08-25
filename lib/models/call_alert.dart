enum CallAlertSeverity { none, caution, warning }

/// Emitted by Call Guard when a live (speakerphone) call transcript matches
/// a known scam pattern. `matchedKeywords` come from the offline rule-based
/// pass; `aiReasoning` is only populated when the transcript was ambiguous
/// enough to be escalated to the Claude API — see
/// lib/services/call_guard/scam_classifier.dart.
class CallAlert {
  final CallAlertSeverity severity;
  final String userFacingMessage;
  final List<String> matchedKeywords;
  final String? aiReasoning;
  final DateTime detectedAt;

  const CallAlert({
    required this.severity,
    required this.userFacingMessage,
    this.matchedKeywords = const [],
    this.aiReasoning,
    required this.detectedAt,
  });
}
