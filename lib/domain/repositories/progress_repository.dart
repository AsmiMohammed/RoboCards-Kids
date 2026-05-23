import 'package:robocards_kids/domain/entities/result_summary.dart';

abstract class ProgressRepository {
  Future<ResultSummary> loadSummary();
  Future<void> saveSummary(ResultSummary summary);
}
