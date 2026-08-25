/// Result of a single QR-guard scan pass. See
/// lib/services/qr_guard/qr_guard_service.dart for how this gets built.
class QrScanResult {
  final String decodedPayload;
  final String? extractedVpa;
  final String? merchantNameOnScreen;
  final int codesDetectedInFrame;
  final bool isFlagged;
  final String? flagReason;

  const QrScanResult({
    required this.decodedPayload,
    this.extractedVpa,
    this.merchantNameOnScreen,
    required this.codesDetectedInFrame,
    required this.isFlagged,
    this.flagReason,
  });
}
