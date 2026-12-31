import 'dart:convert';
import 'dart:io';

class LocalDatabaseService {
  LocalDatabaseService._();
  static final LocalDatabaseService instance = LocalDatabaseService._();

  final Map<String, dynamic> _store = {};
  File? _dbFile;

  Future<void> init({String? directoryPath}) async {
    final dir = directoryPath ?? Directory.systemTemp.path;
    _dbFile = File('$dir/readya_local_db.json');
    if (await _dbFile!.exists()) {
      try {
        final raw = await _dbFile!.readAsString();
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          _store
            ..clear()
            ..addAll(decoded);
        }
      } catch (_) {
        // Keep empty store if file is corrupted.
      }
    }
  }

  Future<void> put(String key, dynamic value) async {
    _store[key] = value;
    await _flush();
  }

  T? get<T>(String key) {
    final value = _store[key];
    return value is T ? value : null;
  }

  Future<void> delete(String key) async {
    _store.remove(key);
    await _flush();
  }

  Future<void> clear() async {
    _store.clear();
    await _flush();
  }

  Future<void> _flush() async {
    final file = _dbFile;
    if (file == null) return;
    await file.writeAsString(jsonEncode(_store));
  }
}
