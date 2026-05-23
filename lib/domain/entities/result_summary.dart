class ResultSummary {
  const ResultSummary({
    required this.lastScore,
    required this.lastTotal,
    required this.bestScore,
    required this.bestTotal,
    required this.completedQuizzes,
  });

  const ResultSummary.empty()
    : lastScore = 0,
      lastTotal = 0,
      bestScore = 0,
      bestTotal = 0,
      completedQuizzes = 0;

  final int lastScore;
  final int lastTotal;
  final int bestScore;
  final int bestTotal;
  final int completedQuizzes;

  bool get hasResults => completedQuizzes > 0 && lastTotal > 0;

  double get lastRatio => lastTotal == 0 ? 0 : lastScore / lastTotal;
  double get bestRatio => bestTotal == 0 ? 0 : bestScore / bestTotal;

  String get badgeTitle {
    if (!hasResults) {
      return 'جاهز للمغامرة';
    }
    if (lastScore == lastTotal) {
      return 'بطل الروبوتيك';
    }
    if (lastRatio >= 0.8) {
      return 'مهندس صغير';
    }
    if (lastRatio >= 0.5) {
      return 'متعلم صغير';
    }
    return 'مستكشف الروبوتيك';
  }

  String get badgeEmoji {
    if (!hasResults) {
      return '🤖';
    }
    if (lastScore == lastTotal) {
      return '🏆';
    }
    if (lastRatio >= 0.8) {
      return '🛠️';
    }
    if (lastRatio >= 0.5) {
      return '🌟';
    }
    return '🚀';
  }

  String get encouragementMessage {
    if (!hasResults) {
      return 'ابدأ أول اختبار قصير واحفظ نتيجتك هنا.';
    }
    if (lastScore == lastTotal) {
      return 'ممتاز جداً! أجبت عن كل الأسئلة بشكل صحيح.';
    }
    if (lastRatio >= 0.8) {
      return 'رائع! بقيت خطوة صغيرة لتصبح بطل الروبوتيك.';
    }
    if (lastRatio >= 0.5) {
      return 'شغل جميل! راجع البطاقات مرة أخرى وسترتفع نتيجتك.';
    }
    return 'بداية موفقة. أعد المراجعة وجرب الاختبار من جديد.';
  }

  String get lastScoreLabel => '$lastScore/$lastTotal';
  String get bestScoreLabel => bestTotal == 0 ? '0/0' : '$bestScore/$bestTotal';

  String get normalizedLastScoreLabel => _formatOutOfTen(lastRatio);
  String get normalizedBestScoreLabel => _formatOutOfTen(bestRatio);

  ResultSummary recordAttempt({required int score, required int total}) {
    final double currentBestRatio = bestTotal == 0 ? -1 : bestRatio;
    final double newRatio = total == 0 ? 0 : score / total;
    final bool shouldReplaceBest =
        newRatio > currentBestRatio ||
        (newRatio == currentBestRatio && score > bestScore);

    return ResultSummary(
      lastScore: score,
      lastTotal: total,
      bestScore: shouldReplaceBest ? score : bestScore,
      bestTotal: shouldReplaceBest ? total : bestTotal,
      completedQuizzes: completedQuizzes + 1,
    );
  }

  Map<String, int> toMap() {
    return <String, int>{
      'lastScore': lastScore,
      'lastTotal': lastTotal,
      'bestScore': bestScore,
      'bestTotal': bestTotal,
      'completedQuizzes': completedQuizzes,
    };
  }

  factory ResultSummary.fromMap(Map<String, Object?> map) {
    return ResultSummary(
      lastScore: map['lastScore'] as int? ?? 0,
      lastTotal: map['lastTotal'] as int? ?? 0,
      bestScore: map['bestScore'] as int? ?? 0,
      bestTotal: map['bestTotal'] as int? ?? 0,
      completedQuizzes: map['completedQuizzes'] as int? ?? 0,
    );
  }

  String _formatOutOfTen(double ratio) {
    final double value = ratio * 10;
    final bool whole = value == value.roundToDouble();
    final String number = whole
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(1);
    return '$number/10';
  }
}
