class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
    required this.emoji,
  });

  final String id;
  final String prompt;
  final List<String> options;
  final String correctAnswer;
  final String explanation;
  final String emoji;

  bool isCorrect(String answer) => answer == correctAnswer;
}
