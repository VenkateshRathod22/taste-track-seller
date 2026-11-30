import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Where the till keeps what it needs offline (docs/POS_PLAN.md §9): the
/// last setup, catalogue and price snapshot, the cashiers' offline PIN
/// checks, and the queue of sales waiting to sync. Plain JSON documents,
/// each written whole (to a temp file, then renamed) so a crash mid-write
/// never leaves half a queue.
abstract class PosOfflineStore {
  Future<Map<String, dynamic>?> read(String name);
  Future<void> write(String name, Map<String, dynamic> value);
}

class PosFileStore implements PosOfflineStore {
  PosFileStore({Future<Directory> Function()? directory})
      : _directory = directory ?? getApplicationSupportDirectory;

  final Future<Directory> Function() _directory;

  Future<File> _file(String name) async {
    final dir = Directory('${(await _directory()).path}/pos');
    if (!await dir.exists()) await dir.create(recursive: true);
    return File('${dir.path}/$name.json');
  }

  @override
  Future<Map<String, dynamic>?> read(String name) async {
    try {
      final file = await _file(name);
      if (!await file.exists()) return null;
      final decoded = jsonDecode(await file.readAsString());
      return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
    } catch (_) {
      return null; // a damaged cache is a missing cache
    }
  }

  @override
  Future<void> write(String name, Map<String, dynamic> value) async {
    final file = await _file(name);
    final temp = File('${file.path}.tmp');
    await temp.writeAsString(jsonEncode(value), flush: true);
    await temp.rename(file.path);
  }
}

/// For tests: nothing touches the disk.
class PosMemoryStore implements PosOfflineStore {
  final docs = <String, Map<String, dynamic>>{};

  @override
  Future<Map<String, dynamic>?> read(String name) async =>
      docs[name] == null ? null : jsonDecode(jsonEncode(docs[name]));

  @override
  Future<void> write(String name, Map<String, dynamic> value) async =>
      docs[name] = jsonDecode(jsonEncode(value));
}
