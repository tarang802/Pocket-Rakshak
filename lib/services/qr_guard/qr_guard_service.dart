import '../../core/utils/result.dart';
import '../../models/qr_scan_result.dart';

/// Guardian 1 — decodes payment QR codes fully on-device (Google ML Kit)
/// and flags tampering before payment. See docs/ARCHITECTURE.md for the
/// full decode → cross-check → flag pipeline and its honest scope.
abstract class QrGuardService {
  /// Decodes whatever QR code(s) are visible in [imageBytes] and evaluates
  /// them against [merchantNameOnScreen] where available.
  Future<Result<QrScanResult>> scanFrame({
    required List<int> imageBytes,
    String? merchantNameOnScreen,
  });
}

class QrGuardServiceImpl implements QrGuardService {
  @override
  Future<Result<QrScanResult>> scanFrame({
    required List<int> imageBytes,
    String? merchantNameOnScreen,
  }) async {
    // TODO(event): wire up google_mlkit_barcode_scanning.BarcodeScanner
    //   1. decode all barcodes in frame
    //   2. if codes.length > AppConstants.maxQrCodesPerFrameBeforeFlag -> flag
    //   3. extract VPA from the UPI deep-link payload
    //   4. cross-check extracted VPA / payee name against merchantNameOnScreen
    throw UnimplementedError('QrGuardService.scanFrame — build during event window');
  }
}
