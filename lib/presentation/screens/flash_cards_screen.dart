import 'package:flutter/material.dart';
import 'package:robocards_kids/core/constants/app_colors.dart';
import 'package:robocards_kids/domain/entities/flash_card.dart';
import 'package:robocards_kids/domain/entities/lesson_category.dart';
import 'package:robocards_kids/presentation/widgets/app_background.dart';
import 'package:robocards_kids/presentation/widgets/flash_flip_card.dart';
import 'package:robocards_kids/presentation/widgets/progress_pill.dart';

class FlashCardsScreen extends StatefulWidget {
  const FlashCardsScreen({super.key, required this.category});

  final LessonCategory category;

  @override
  State<FlashCardsScreen> createState() => _FlashCardsScreenState();
}

class _FlashCardsScreenState extends State<FlashCardsScreen> {
  int _currentIndex = 0;
  int _knownCount = 0;
  int _unknownCount = 0;
  bool _isFlipped = false;
  bool _isCompleted = false;

  void _markCard(bool knewIt) {
    if (_isCompleted) {
      return;
    }

    setState(() {
      if (knewIt) {
        _knownCount++;
      } else {
        _unknownCount++;
      }

      if (_currentIndex == widget.category.flashCards.length - 1) {
        _isCompleted = true;
        return;
      }

      _currentIndex++;
      _isFlipped = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<FlashCard> cards = widget.category.flashCards;
    if (cards.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.category.title)),
        body: AppBackground(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const Text('🃏', style: TextStyle(fontSize: 56)),
                        const SizedBox(height: 12),
                        Text(
                          'لا توجد بطاقات في هذا الدرس حالياً.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'أضف الأسئلة والأجوبة داخل ملف البيانات ثم ارجع لهذه الصفحة.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 18),
                        FilledButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('ارجع للدروس'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final double progress = _isCompleted
        ? 1
        : (_currentIndex + 1) / cards.length;

    return Scaffold(
      appBar: AppBar(title: Text(widget.category.title)),
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: _isCompleted
                ? _CompletionView(
                    category: widget.category,
                    knownCount: _knownCount,
                    unknownCount: _unknownCount,
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          ProgressPill(
                            label:
                                'البطاقة ${_currentIndex + 1} من ${cards.length}',
                            emoji: '🃏',
                          ),
                          const Spacer(),
                          ProgressPill(
                            label: 'عرفتها $_knownCount',
                            emoji: '✅',
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(value: progress),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'اضغط على البطاقة لتقليبها ومعرفة الجواب.',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: Center(
                          child: FlipFlashCard(
                            emoji: cards[_currentIndex].emoji,
                            frontText: cards[_currentIndex].question,
                            backText: cards[_currentIndex].answer,
                            isFlipped: _isFlipped,
                            onTap: () {
                              setState(() {
                                _isFlipped = !_isFlipped;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _markCard(false),
                              icon: const Icon(Icons.refresh_rounded),
                              label: const Text('ما عرفتهاش'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () => _markCard(true),
                              icon: const Icon(Icons.check_circle_rounded),
                              label: const Text('عرفتها'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _CompletionView extends StatelessWidget {
  const _CompletionView({
    required this.category,
    required this.knownCount,
    required this.unknownCount,
  });

  final LessonCategory category;
  final int knownCount;
  final int unknownCount;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text('🎉', style: TextStyle(fontSize: 56)),
              const SizedBox(height: 10),
              Text(
                'كملتي درس ${category.title}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              Text(
                'ممتاز! دابا تقدر تراجع درس آخر أو تمشي للاختبار السريع.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 18),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _SummaryBox(
                      color: AppColors.paleMint,
                      emoji: '✅',
                      label: 'عرفتها',
                      value: knownCount.toString(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SummaryBox(
                      color: AppColors.paleYellow,
                      emoji: '🔁',
                      label: 'راجعها',
                      value: unknownCount.toString(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('ارجع للدروس'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryBox extends StatelessWidget {
  const _SummaryBox({
    required this.color,
    required this.emoji,
    required this.label,
    required this.value,
  });

  final Color color;
  final String emoji;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: <Widget>[
          Text(emoji, style: const TextStyle(fontSize: 28)),
          const SizedBox(height: 8),
          Text(value, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
