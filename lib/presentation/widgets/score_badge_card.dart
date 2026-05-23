import 'package:flutter/material.dart';
import 'package:robocards_kids/core/constants/app_colors.dart';
import 'package:robocards_kids/domain/entities/result_summary.dart';

class ScoreBadgeCard extends StatelessWidget {
  const ScoreBadgeCard({super.key, required this.summary});

  final ResultSummary summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          colors: <Color>[
            Color(0xFFFFFFFF),
            Color(0xFFEAF6FF),
            Color(0xFFFFF0D2),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x16000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 74,
                height: 74,
                decoration: BoxDecoration(
                  color: AppColors.sunflower.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Center(
                  child: Text(
                    summary.badgeEmoji,
                    style: const TextStyle(fontSize: 38),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      summary.badgeTitle,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'نتيجتك الأخيرة: ${summary.lastScoreLabel}',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Text(
                      'على مقياس الشارات: ${summary.normalizedLastScoreLabel}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.blueberry,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            color: Colors.white.withValues(alpha: 0.88),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '🏅 نظام الشارات',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  const _BadgeRule(label: '5/10', title: 'متعلم صغير'),
                  const SizedBox(height: 8),
                  const _BadgeRule(label: '8/10', title: 'مهندس صغير'),
                  const SizedBox(height: 8),
                  const _BadgeRule(label: '10/10', title: 'بطل الروبوتيك'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeRule extends StatelessWidget {
  const _BadgeRule({required this.label, required this.title});

  final String label;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.paleBlue,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.bodyLarge),
        ),
      ],
    );
  }
}
