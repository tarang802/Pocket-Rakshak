import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../models/trust_score.dart';

/// Encrypted on-device storage for the one thing that genuinely needs to
/// persist across sessions: the behavioral baseline. Nothing here is ever
/// synced off-device. See docs/ARCHITECTURE.md privacy table.
class SecureStorageService {
  final FlutterSecureStorage _storage;

  static const _baselineKey = 'behavioral_baseline_v1';

  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  Future<void> saveBaseline(BehavioralBaseline baseline) async {
    // TODO(event): serialize BehavioralBaseline to JSON and write via
    // _storage.write(key: _baselineKey, value: jsonEncode(...)).
    throw UnimplementedError('SecureStorageService.saveBaseline — build during event window');
  }

  Future<BehavioralBaseline?> loadBaseline() async {
    final raw = await _storage.read(key: _baselineKey);
    if (raw == null) return null;
    // TODO(event): deserialize jsonDecode(raw) back into BehavioralBaseline.
    throw UnimplementedError('SecureStorageService.loadBaseline — build during event window');
  }

  Future<void> clearAll() => _storage.deleteAll();
}
