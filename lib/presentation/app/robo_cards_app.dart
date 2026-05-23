import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:robocards_kids/core/constants/app_colors.dart';
import 'package:robocards_kids/core/theme/app_theme.dart';
import 'package:robocards_kids/data/repositories/local_file_progress_repository.dart';
import 'package:robocards_kids/data/repositories/local_learning_repository.dart';
import 'package:robocards_kids/domain/entities/result_summary.dart';
import 'package:robocards_kids/domain/repositories/learning_repository.dart';
import 'package:robocards_kids/domain/repositories/progress_repository.dart';
import 'package:robocards_kids/presentation/screens/home_screen.dart';
import 'package:robocards_kids/presentation/widgets/app_background.dart';

class RoboCardsApp extends StatefulWidget {
  const RoboCardsApp({super.key});

  @override
  State<RoboCardsApp> createState() => _RoboCardsAppState();
}

class _RoboCardsAppState extends State<RoboCardsApp> {
  final LearningRepository _learningRepository = LocalLearningRepository();
  final ProgressRepository _progressRepository = LocalFileProgressRepository();

  ResultSummary _summary = const ResultSummary.empty();
  bool _isReady = false;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final ResultSummary storedSummary = await _progressRepository.loadSummary();

    if (!mounted) {
      return;
    }

    setState(() {
      _summary = storedSummary;
      _isReady = true;
    });
  }

  Future<ResultSummary> _saveQuizResult(int score, int total) async {
    final ResultSummary updatedSummary = _summary.recordAttempt(
      score: score,
      total: total,
    );
    await _progressRepository.saveSummary(updatedSummary);

    if (mounted) {
      setState(() {
        _summary = updatedSummary;
      });
    }

    return updatedSummary;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RoboCards Kids',
      theme: AppTheme.build(),
      locale: const Locale('ar'),
      supportedLocales: const <Locale>[Locale('ar')],
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (BuildContext context, Widget? child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: _isReady
          ? HomeScreen(
              learningRepository: _learningRepository,
              resultSummary: _summary,
              onQuizCompleted: _saveQuizResult,
            )
          : const _LoadingScreen(),
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: AppBackground(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              CircularProgressIndicator(),
              SizedBox(height: 20),
              Text(
                'RoboCards Kids',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'نُجهّز الدروس والبطاقات...',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
