import 'dart:convert';
import 'dart:io';

import 'package:robocards_kids/domain/entities/result_summary.dart';
import 'package:robocards_kids/domain/repositories/progress_repository.dart';

class LocalFileProgressRepository implements ProgressRepository {
  static const String _fileName = 'robocards_kids_progress.json';

  @override
  Future<ResultSummary> loadSummary() async {
    try {
      final File file = await _resolveFile();
      if (!await file.exists()) {
        return const ResultSummary.empty();
      }

      final String rawJson = await file.readAsString();
      final Map<String, Object?> payload = Map<String, Object?>.from(
        jsonDecode(rawJson) as Map<String, dynamic>,
      );

      return ResultSummary.fromMap(payload);
    } catch (_) {
      return const ResultSummary.empty();
    }
  }

  @override
  Future<void> saveSummary(ResultSummary summary) async {
    try {
      final File file = await _resolveFile();
      await file.writeAsString(jsonEncode(summary.toMap()), flush: true);
    } catch (_) {
      // The app keeps working even if the device refuses file writes.
    }
  }

  Future<File> _resolveFile() async {
    final Directory baseDirectory = Directory.systemTemp;
    if (!await baseDirectory.exists()) {
      await baseDirectory.create(recursive: true);
    }

    return File('${baseDirectory.path}${Platform.pathSeparator}$_fileName');
  }
}
