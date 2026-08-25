import 'dart:async';

import '../../models/call_alert.dart';
import 'scam_classifier.dart';
import 'speech_to_text_service.dart';

/// Ties speech-to-text + the hybrid classifier together into the Guardian-3
/// user flow: user taps "Protect this call" -> speaker on -> transcribe ->
/// classify -> alert. See docs/ARCHITECTURE.md.
class CallGuardService {
  final SpeechToTextService _stt;
  final ScamClassifier _classifier;

  final _alertController = StreamController<CallAlert>.broadcast();
  Stream<CallAlert> get alertStream => _alertController.stream;

  StreamSubscription<String>? _sttSubscription;

  CallGuardService(this._stt, this._classifier);

  Future<void> protectThisCall() async {
    final granted = await _stt.requestPermission();
    if (!granted) {
      // TODO(event): surface a clear "microphone permission needed" state
      // to the UI rather than failing silently.
      return;
    }

    await _stt.startListening();
    _sttSubscription = _stt.transcriptStream.listen((chunk) async {
      // TODO(event): call _classifier.classify(chunk), push resulting
      // CallAlert (if any) onto _alertController.
    });
  }

  Future<void> stopProtecting() async {
    await _sttSubscription?.cancel();
    await _stt.stopListening();
  }
}
