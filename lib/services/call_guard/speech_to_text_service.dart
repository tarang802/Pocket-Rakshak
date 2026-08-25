import 'dart:async';

/// Wraps `speech_to_text` for the opt-in, speakerphone-based call
/// transcription described in docs/ARCHITECTURE.md, Guardian 3. Only ever
/// active while the user has explicitly tapped "Protect this call".
abstract class SpeechToTextService {
  Stream<String> get transcriptStream;

  Future<bool> requestPermission();
  Future<void> startListening();
  Future<void> stopListening();
}

class SpeechToTextServiceImpl implements SpeechToTextService {
  final _controller = StreamController<String>.broadcast();

  @override
  Stream<String> get transcriptStream => _controller.stream;

  @override
  Future<bool> requestPermission() async {
    // TODO(event): speech_to_text.SpeechToText().initialize()
    throw UnimplementedError('SpeechToTextService.requestPermission — build during event window');
  }

  @override
  Future<void> startListening() async {
    // TODO(event): start rolling-window listen() calls
    // (AppConstants.sttRollingWindow), pipe partial results into
    // _controller so ScamClassifier can evaluate as the call progresses.
    throw UnimplementedError('SpeechToTextService.startListening — build during event window');
  }

  @override
  Future<void> stopListening() async {
    // TODO(event): stop the recognizer and ensure no audio buffer persists
    // — nothing here should be written to disk. See docs/ARCHITECTURE.md.
  }
}
