import 'package:flutter_test/flutter_test.dart';
import 'package:pocketrakshak/services/qr_guard/qr_guard_service.dart';

void main() {
  group('QrGuardService', () {
    // TODO(event): unskip once QrGuardServiceImpl.scanFrame is implemented.
    // Cases to cover:
    //  - a single clean QR code with matching merchant name -> not flagged
    //  - two overlapping codes in one frame -> flagged, flagReason set
    //  - decoded VPA that doesn't match merchantNameOnScreen -> flagged
    test(
      'scanFrame is implemented during the event window',
      () {
        final service = QrGuardServiceImpl();
        expect(
          service.scanFrame(imageBytes: const []),
          throwsUnimplementedError,
        );
      },
      skip: 'placeholder until QrGuardServiceImpl is built live at the event',
    );
  });
}
