import 'package:flutter/material.dart';
import 'package:robocards_kids/domain/entities/result_summary.dart';
import 'package:robocards_kids/presentation/widgets/app_background.dart';
import 'package:robocards_kids/presentation/widgets/score_badge_card.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key, required this.summary});

  final ResultSummary summary;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('النتائج')),
      body: AppBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: <Widget>[
              if (summary.hasResults) ...<Widget>[
                ScoreBadgeCard(summary: summary),
                const SizedBox(height: 16),
                _StatsRow(summary: summary),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '💬 رسالة تشجيع',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          summary.encouragementMessage,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ] else ...<Widget>[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      children: <Widget>[
                        const Text('🤖', style: TextStyle(fontSize: 60)),
                        const SizedBox(height: 10),
                        Text(
                          'ما زال ما عندك حتى نتيجة محفوظة.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'ابدأ الاختبار السريع من الصفحة الرئيسية، ومن بعد غادي تبان لك الشارة ديالك هنا.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => Navigator.of(
                  context,
                ).popUntil((Route<dynamic> route) => route.isFirst),
                child: const Text('ارجع للرئيسية'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.summary});

  final ResultSummary summary;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: _StatCard(
            title: 'آخر نتيجة',
            value: summary.lastScoreLabel,
            helper: summary.normalizedLastScoreLabel,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            title: 'أفضل نتيجة',
            value: summary.bestScoreLabel,
            helper: summary.normalizedBestScoreLabel,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            title: 'مرات اللعب',
            value: summary.completedQuizzes.toString(),
            helper: 'اختبار',
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.helper,
  });

  final String title;
  final String value;
  final String helper;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Column(
          children: <Widget>[
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Text(value, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(helper, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
