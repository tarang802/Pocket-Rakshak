/// App-wide constants. Keep tunables here rather than scattered as magic
/// numbers through the services — makes the demo easy to re-tune live.
class AppConstants {
  AppConstants._();

  static const String appName = 'PocketRakshak';

  // Trust Score
  static const int baselineWindowSeconds = 18;
  static const double anomalyZScoreThreshold = 2.0;

  // QR Guard
  static const int maxQrCodesPerFrameBeforeFlag = 2;

  // Call Guard
  static const Duration sttRollingWindow = Duration(seconds: 6);

  // AI layer
  static const String claudeModelEnvKey = 'CLAUDE_MODEL';
  static const String claudeApiKeyEnvKey = 'CLAUDE_API_KEY';
}
