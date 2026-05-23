import 'package:flutter/material.dart';
import 'package:robocards_kids/core/constants/app_colors.dart';
import 'package:robocards_kids/domain/entities/quiz_question.dart';
import 'package:robocards_kids/domain/entities/result_summary.dart';
import 'package:robocards_kids/presentation/screens/results_screen.dart';
import 'package:robocards_kids/presentation/widgets/app_background.dart';
import 'package:robocards_kids/presentation/widgets/feedback_banner.dart';
import 'package:robocards_kids/presentation/widgets/progress_pill.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.questions,
    required this.onQuizCompleted,
  });

  final List<QuizQuestion> questions;
  final Future<ResultSummary> Function(int score, int total) onQuizCompleted;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0;
  String? _selectedAnswer;
  bool _isAnswered = false;
  bool _isSaving = false;

  void _selectAnswer(String answer) {
    if (_isAnswered) {
      return;
    }

    final QuizQuestion currentQuestion = widget.questions[_currentIndex];

    setState(() {
      _selectedAnswer = answer;
      _isAnswered = true;
      if (currentQuestion.isCorrect(answer)) {
        _score++;
      }
    });
  }

  Future<void> _goNext() async {
    if (!_isAnswered || _isSaving) {
      return;
    }

    if (_currentIndex < widget.questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
        _isAnswered = false;
      });
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final ResultSummary summary = await widget.onQuizCompleted(
      _score,
      widget.questions.length,
    );

    if (!mounted) {
      return;
    }

    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => ResultsScreen(summary: summary),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final QuizQuestion question = widget.questions[_currentIndex];
    final bool isLastQuestion = _currentIndex == widget.questions.length - 1;

    return Scaffold(
      appBar: AppBar(title: const Text('اختبار سريع')),
      body: AppBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: <Widget>[
              Row(
                children: <Widget>[
                  ProgressPill(
                    label:
                        'السؤال ${_currentIndex + 1} من ${widget.questions.length}',
                    emoji: '❓',
                  ),
                  const Spacer(),
                  ProgressPill(label: 'النقطة $_score', emoji: '⭐'),
                ],
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: (_currentIndex + 1) / widget.questions.length,
                ),
              ),
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        question.emoji,
                        style: const TextStyle(fontSize: 40),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        question.prompt,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ...question.options.map((String option) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _OptionTile(
                    option: option,
                    isAnswered: _isAnswered,
                    isCorrect: question.isCorrect(option),
                    isSelected: _selectedAnswer == option,
                    onTap: () => _selectAnswer(option),
                  ),
                );
              }),
              if (_isAnswered) ...<Widget>[
                const SizedBox(height: 8),
                FeedbackBanner(
                  isCorrect: question.isCorrect(_selectedAnswer!),
                  message: question.explanation,
                ),
              ],
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _isAnswered ? _goNext : null,
                icon: Icon(
                  isLastQuestion
                      ? Icons.emoji_events_rounded
                      : Icons.arrow_back_rounded,
                ),
                label: Text(isLastQuestion ? 'أنهِ الاختبار' : 'السؤال التالي'),
              ),
              if (_isSaving) ...<Widget>[
                const SizedBox(height: 14),
                const Center(
                  child: CircularProgressIndicator(color: AppColors.blueberry),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.option,
    required this.isAnswered,
    required this.isCorrect,
    required this.isSelected,
    required this.onTap,
  });

  final String option;
  final bool isAnswered;
  final bool isCorrect;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = _backgroundColor();
    final Color borderColor = _borderColor();
    final IconData icon = _icon();

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: isAnswered ? null : onTap,
        borderRadius: BorderRadius.circular(24),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: borderColor, width: 2),
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  option,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Icon(icon, color: borderColor, size: 28),
            ],
          ),
        ),
      ),
    );
  }

  Color _backgroundColor() {
    if (!isAnswered) {
      return Colors.white.withValues(alpha: 0.92);
    }
    if (isCorrect) {
      return AppColors.paleMint;
    }
    if (isSelected) {
      return const Color(0xFFFFE8E8);
    }
    return Colors.white.withValues(alpha: 0.82);
  }

  Color _borderColor() {
    if (!isAnswered) {
      return AppColors.blueberry;
    }
    if (isCorrect) {
      return AppColors.success;
    }
    if (isSelected) {
      return AppColors.danger;
    }
    return const Color(0xFFD7DFEE);
  }

  IconData _icon() {
    if (!isAnswered) {
      return Icons.radio_button_unchecked_rounded;
    }
    if (isCorrect) {
      return Icons.check_circle_rounded;
    }
    if (isSelected) {
      return Icons.cancel_rounded;
    }
    return Icons.circle_outlined;
  }
}
