import 'package:robocards_kids/data/robotics_cards_data.dart' as raw_cards;
import 'package:robocards_kids/domain/entities/flash_card.dart';
import 'package:robocards_kids/domain/entities/lesson_category.dart';
import 'package:robocards_kids/domain/entities/quiz_question.dart';

abstract final class RoboticsContent {
  static final List<LessonCategory> categories = _buildCategories();

  static final List<QuizQuestion> quizQuestions = <QuizQuestion>[
    const QuizQuestion(
      id: 'quiz_1',
      prompt: 'الروبوت هو:',
      options: <String>[
        'آلة ذكية تنفذ أوامر',
        'دفتر للرسم',
        'لعبة بلا تعليمات',
      ],
      correctAnswer: 'آلة ذكية تنفذ أوامر',
      explanation: 'الروبوت يستقبل أوامر وينفذ مهمة أو حركة مفيدة.',
      emoji: '🤖',
    ),
    const QuizQuestion(
      id: 'quiz_2',
      prompt: 'LED هو:',
      options: <String>['مصباح صغير يضيء', 'نوع من الورق', 'زر كبير'],
      correctAnswer: 'مصباح صغير يضيء',
      explanation: 'LED قطعة إلكترونية صغيرة تعطي ضوءاً.',
      emoji: '💡',
    ),
    const QuizQuestion(
      id: 'quiz_3',
      prompt: 'إذا ركبنا LED بالعكس فغالباً:',
      options: <String>['لا يضيء', 'يصبح حساساً', 'يصدر موسيقى'],
      correctAnswer: 'لا يضيء',
      explanation: 'اتجاه تركيب LED مهم حتى تمر الكهرباء بالشكل الصحيح.',
      emoji: '🔄',
    ),
    const QuizQuestion(
      id: 'quiz_4',
      prompt: 'نستعمل المقاومة مع LED حتى:',
      options: <String>[
        'نحميه من التيار الكبير',
        'نجعله أكبر حجماً',
        'نغير لونه كل مرة',
      ],
      correctAnswer: 'نحميه من التيار الكبير',
      explanation: 'المقاومة تقلل التيار وتحافظ على سلامة LED.',
      emoji: '🛡️',
    ),
    const QuizQuestion(
      id: 'quiz_5',
      prompt: 'الزر Button هو:',
      options: <String>['مدخل يعطي أمراً', 'مصباح يضيء', 'سلك أرضي'],
      correctAnswer: 'مدخل يعطي أمراً',
      explanation: 'عند الضغط على الزر ترسل إشارة إلى اللوحة.',
      emoji: '🔘',
    ),
    const QuizQuestion(
      id: 'quiz_6',
      prompt: 'عندما نضغط الزر فإن اللوحة:',
      options: <String>['تقرأ إشارة جديدة', 'تنطفئ فوراً', 'تصبح حاسوباً'],
      correctAnswer: 'تقرأ إشارة جديدة',
      explanation: 'اللوحة تعرف أن الزر تغيرت حالته فتتصرف حسب البرنامج.',
      emoji: '✋',
    ),
    const QuizQuestion(
      id: 'quiz_7',
      prompt: 'الحساس Sensor هو جزء:',
      options: <String>[
        'يجمع معلومات من العالم الحقيقي',
        'يكتب البرنامج وحده',
        'يشحن البطارية فقط',
      ],
      correctAnswer: 'يجمع معلومات من العالم الحقيقي',
      explanation: 'الحساس يخبر الروبوت بما يراه أو يحسه حوله.',
      emoji: '🛰️',
    ),
    const QuizQuestion(
      id: 'quiz_8',
      prompt: 'حساس الضوء يساعدنا على:',
      options: <String>['معرفة شدة الإضاءة', 'تشغيل الماء', 'ربط الأسلاك'],
      correctAnswer: 'معرفة شدة الإضاءة',
      explanation: 'يقيس إن كان المكان مضيئاً أو مظلماً.',
      emoji: '🌞',
    ),
    const QuizQuestion(
      id: 'quiz_9',
      prompt: 'حساس المسافة مفيد لكي:',
      options: <String>['يكتشف الحواجز القريبة', 'يطبع الأوراق', 'يلون الشاشة'],
      correctAnswer: 'يكتشف الحواجز القريبة',
      explanation: 'بهذا يتجنب الروبوت الاصطدام.',
      emoji: '📏',
    ),
    const QuizQuestion(
      id: 'quiz_10',
      prompt: 'Arduino أو MakerBoard هي:',
      options: <String>[
        'لوحة تتحكم في المشروع',
        'كتاب للقراءة',
        'حقيبة مدرسية',
      ],
      correctAnswer: 'لوحة تتحكم في المشروع',
      explanation: 'هي التي تقرأ الأوامر وتشغل الأجزاء المختلفة.',
      emoji: '🧰',
    ),
    const QuizQuestion(
      id: 'quiz_11',
      prompt: 'GND يعني غالباً:',
      options: <String>['الطرف الأرضي أو السالب', 'زر التشغيل', 'لون الشاشة'],
      correctAnswer: 'الطرف الأرضي أو السالب',
      explanation: 'GND جزء مهم لإكمال الدارة الكهربائية.',
      emoji: '⚫',
    ),
    const QuizQuestion(
      id: 'quiz_12',
      prompt: 'نستعمل كابل USB غالباً من أجل:',
      options: <String>[
        'ربط اللوحة بالحاسوب أو الطاقة',
        'إضاءة LED',
        'قياس الحرارة',
      ],
      correctAnswer: 'ربط اللوحة بالحاسوب أو الطاقة',
      explanation: 'كابل USB ينقل البرنامج أو الطاقة إلى اللوحة.',
      emoji: '💻',
    ),
    const QuizQuestion(
      id: 'quiz_13',
      prompt: 'السلكان الأحمر والأسود يرتبطان غالباً بـ:',
      options: <String>['الطاقة و GND', 'الورق والمقص', 'الضوء والصوت'],
      correctAnswer: 'الطاقة و GND',
      explanation: 'هذه ألوان شائعة لأسلاك التغذية والمرجع الأرضي.',
      emoji: '🔴',
    ),
    const QuizQuestion(
      id: 'quiz_14',
      prompt: 'قبل أن نغير التوصيل يجب:',
      options: <String>['فصل الطاقة أولاً', 'الركض بسرعة', 'هز اللوحة'],
      correctAnswer: 'فصل الطاقة أولاً',
      explanation: 'السلامة تأتي أولاً قبل أي تعديل في الأسلاك.',
      emoji: '🔌',
    ),
    const QuizQuestion(
      id: 'quiz_15',
      prompt: 'يجب أن يبقى الماء بعيداً عن اللوحة لأن:',
      options: <String>[
        'الماء قد يفسد الإلكترونيات',
        'الماء يشحن البطارية',
        'الماء يزيد سرعة الروبوت',
      ],
      correctAnswer: 'الماء قد يفسد الإلكترونيات',
      explanation: 'الماء قد يسبب تلفاً أو خطراً على الدارة.',
      emoji: '💧',
    ),
    const QuizQuestion(
      id: 'quiz_16',
      prompt: 'إذا رأيت سلكاً مكشوفاً فعليك أن:',
      options: <String>['لا تلمسه وتخبر المعلم', 'تسحبه بقوة', 'تبلله بالماء'],
      correctAnswer: 'لا تلمسه وتخبر المعلم',
      explanation: 'هذا هو التصرف الصحيح والآمن داخل الورشة.',
      emoji: '🚫',
    ),
    const QuizQuestion(
      id: 'quiz_17',
      prompt: 'في البرمجة: إذا ضغطت الزر فاضئ LED. هذا مثال على:',
      options: <String>['شرط إذا ... فـ', 'رسم هندسي', 'حساب الضرب'],
      correctAnswer: 'شرط إذا ... فـ',
      explanation: 'الشرط يربط بين حدث ونتيجة داخل البرنامج.',
      emoji: '🧩',
    ),
    const QuizQuestion(
      id: 'quiz_18',
      prompt: 'الأمر "كرر 3 مرات" يعني:',
      options: <String>[
        'إعادة نفس العمل 3 مرات',
        'إيقاف البرنامج',
        'حذف السؤال',
      ],
      correctAnswer: 'إعادة نفس العمل 3 مرات',
      explanation: 'هذا يسمى تكراراً في البرمجة.',
      emoji: '🔁',
    ),
    const QuizQuestion(
      id: 'quiz_19',
      prompt: 'إذا اكتشف الحساس حاجزاً أمام الروبوت فمن الأفضل أن:',
      options: <String>['يتوقف أو يغير الاتجاه', 'يقفز دائماً', 'ينطفئ الهاتف'],
      correctAnswer: 'يتوقف أو يغير الاتجاه',
      explanation: 'بهذه الطريقة يتجنب الروبوت الاصطدام.',
      emoji: '🚧',
    ),
    const QuizQuestion(
      id: 'quiz_20',
      prompt: 'المنفذ الرقمي في اللوحة يستعمل غالباً مع:',
      options: <String>['تشغيل وإطفاء', 'سباحة الروبوت', 'رسم الصور'],
      correctAnswer: 'تشغيل وإطفاء',
      explanation: 'المنفذ الرقمي يتعامل مع حالات بسيطة مثل 0 و1.',
      emoji: '1️⃣',
    ),
  ];

  static List<LessonCategory> _buildCategories() {
    const List<String> lessonOrder = <String>[
      'ما هو الروبوت؟',
      'LED',
      'Button',
      'Sensors',
      'Arduino / MakerBoard',
      'السلامة',
    ];

    const Map<String, _LessonMeta> metadata = <String, _LessonMeta>{
      'ما هو الروبوت؟': _LessonMeta(
        id: 'robot',
        subtitle: 'الأساسيات والأجزاء المهمة',
        emoji: '🤖',
      ),
      'LED': _LessonMeta(
        id: 'led',
        subtitle: 'الضوء والتوصيل الصحيح',
        emoji: '💡',
      ),
      'Button': _LessonMeta(
        id: 'button',
        subtitle: 'الضغط والتحكم في الأوامر',
        emoji: '🔘',
      ),
      'Sensors': _LessonMeta(
        id: 'sensors',
        subtitle: 'الروبوت يرى ويحس',
        emoji: '🛰️',
      ),
      'Arduino / MakerBoard': _LessonMeta(
        id: 'board',
        subtitle: 'اللوحة والأسلاك والبرمجة',
        emoji: '🧰',
      ),
      'السلامة': _LessonMeta(
        id: 'safety',
        subtitle: 'نتعلم ونحافظ على سلامتنا',
        emoji: '🦺',
      ),
    };

    final Map<String, List<FlashCard>> groupedCards =
        <String, List<FlashCard>>{};

    for (final raw_cards.FlashCard card in raw_cards.roboticsCards) {
      groupedCards
          .putIfAbsent(card.lesson, () => <FlashCard>[])
          .add(
            FlashCard(
              id: '${card.lesson}_${groupedCards[card.lesson]?.length ?? 0}',
              question: card.question,
              answer: card.answer,
              emoji: metadata[card.lesson]?.emoji ?? '🃏',
            ),
          );
    }

    return lessonOrder
        .map(
          (String lesson) => LessonCategory(
            id: metadata[lesson]!.id,
            title: lesson,
            subtitle: metadata[lesson]!.subtitle,
            emoji: metadata[lesson]!.emoji,
            flashCards: groupedCards[lesson] ?? const <FlashCard>[],
          ),
        )
        .toList(growable: false);
  }
}

class _LessonMeta {
  const _LessonMeta({
    required this.id,
    required this.subtitle,
    required this.emoji,
  });

  final String id;
  final String subtitle;
  final String emoji;
}
