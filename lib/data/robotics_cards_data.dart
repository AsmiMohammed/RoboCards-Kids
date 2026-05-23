class FlashCard {
  const FlashCard({
    required this.lesson,
    required this.question,
    required this.answer,
  });

  final String lesson;
  final String question;
  final String answer;
}

final List<FlashCard> roboticsCards = <FlashCard>[
  FlashCard(
    lesson: 'ما هو الروبوت؟',
    question: 'ما هو الروبوت؟',
    answer: 'الروبوت هو آلة ذكية يمكنها تنفيذ أوامر ومهام باستعمال البرمجة.',
  ),
  FlashCard(
    lesson: 'ما هو الروبوت؟',
    question: 'هل الروبوت يفكر مثل الإنسان؟',
    answer:
        'لا، الروبوت لا يفكر مثل الإنسان، بل ينفذ الأوامر التي نبرمجه عليها.',
  ),
  FlashCard(
    lesson: 'ما هو الروبوت؟',
    question: 'مم يتكوّن الروبوت الصغير عادة؟',
    answer: 'يتكوّن من لوحة تحكم، وأسلاك، وحساسات، وأجزاء مثل LED أو محرك.',
  ),
  FlashCard(
    lesson: 'ما هو الروبوت؟',
    question: 'لماذا نتعلم الروبوتيك في المدرسة؟',
    answer:
        'لأنه يعلمنا التفكير المنطقي، وحل المشكلات، والعمل على مشاريع ممتعة.',
  ),
  FlashCard(
    lesson: 'ما هو الروبوت؟',
    question: 'هل كل آلة تعتبر روبوتاً؟',
    answer: 'لا، الروبوت يكون قابلاً للبرمجة وينفذ أوامر ويتفاعل مع ما حوله.',
  ),
  FlashCard(
    lesson: 'LED',
    question: 'ما هو LED؟',
    answer: 'LED هو مصباح صغير يضيء عندما تمر فيه الكهرباء.',
  ),
  FlashCard(
    lesson: 'LED',
    question: 'لماذا نستعمل LED في مشاريع الروبوتيك؟',
    answer: 'نستعمله لإظهار الضوء أو لإعطاء إشارة مثل: اشتغال النظام أو توقفه.',
  ),
  FlashCard(
    lesson: 'LED',
    question: 'ماذا يحدث إذا ركبنا LED بالعكس؟',
    answer: 'غالباً لن يضيء لأن اتجاه تركيبه مهم لمرور الكهرباء.',
  ),
  FlashCard(
    lesson: 'LED',
    question: 'لماذا نضيف مقاومة مع LED؟',
    answer: 'لكي نحمي LED من تيار كهربائي كبير قد يفسده.',
  ),
  FlashCard(
    lesson: 'LED',
    question: 'كيف نجعل LED يومض؟',
    answer: 'نكتب برنامجاً يشغله ويطفئه عدة مرات بسرعة أو ببطء.',
  ),
  FlashCard(
    lesson: 'Button',
    question: 'ما هو Button؟',
    answer: 'Button هو زر نستعمله لإرسال أمر عند الضغط عليه.',
  ),
  FlashCard(
    lesson: 'Button',
    question: 'ماذا يمكن أن يحدث عند الضغط على الزر؟',
    answer: 'يمكن أن يضيء LED، أو يتحرك محرك، أو يبدأ برنامج معين.',
  ),
  FlashCard(
    lesson: 'Button',
    question: 'هل الزر يعتبر مدخلاً أم مخرجاً؟',
    answer: 'الزر يعتبر مدخلاً لأنه يرسل إشارة إلى اللوحة عندما نضغط عليه.',
  ),
  FlashCard(
    lesson: 'Button',
    question: 'كيف يعرف البرنامج أن الزر مضغوط؟',
    answer: 'اللوحة تقرأ حالة الزر داخل البرنامج وتعرف هل هو مضغوط أم لا.',
  ),
  FlashCard(
    lesson: 'Button',
    question: 'ما الفكرة البرمجية التي نتعلمها من الزر؟',
    answer: 'نتعلم فكرة: إذا ضغطنا الزر، نفّذ أمراً معيناً.',
  ),
  FlashCard(
    lesson: 'Sensors',
    question: 'ما هو الحساس Sensor؟',
    answer:
        'الحساس هو قطعة تكتشف شيئاً من العالم الحقيقي مثل الضوء أو الحرارة أو الحركة.',
  ),
  FlashCard(
    lesson: 'Sensors',
    question: 'ما دور حساس الحركة؟',
    answer: 'حساس الحركة يكتشف وجود حركة أمامه أو بالقرب منه.',
  ),
  FlashCard(
    lesson: 'Sensors',
    question: 'ما الذي يقيسه حساس الضوء؟',
    answer: 'يقيس شدة الإضاءة ويخبرنا هل المكان مضيء أم مظلم.',
  ),
  FlashCard(
    lesson: 'Sensors',
    question: 'لماذا يحتاج الروبوت إلى الحساسات؟',
    answer: 'لكي يعرف ما يحدث حوله ويتخذ تصرفاً مناسباً حسب المعلومة.',
  ),
  FlashCard(
    lesson: 'Sensors',
    question: 'هل قراءة الحساس ثابتة دائماً؟',
    answer: 'لا، القراءة تتغير حسب البيئة مثل الضوء أو المسافة أو الحركة.',
  ),
  FlashCard(
    lesson: 'Arduino / MakerBoard',
    question: 'ما دور Arduino أو MakerBoard؟',
    answer:
        'هي لوحة إلكترونية نبرمجها للتحكم في القطع مثل LED والزر والحساسات.',
  ),
  FlashCard(
    lesson: 'Arduino / MakerBoard',
    question: 'هل Arduino يحتاج إلى برمجة؟',
    answer: 'نعم، نكتب له أوامر حتى يعرف ماذا يفعل.',
  ),
  FlashCard(
    lesson: 'Arduino / MakerBoard',
    question: 'ما فائدة كابل USB مع اللوحة؟',
    answer: 'يستعمل لنقل البرنامج إلى اللوحة أو لتزويدها بالطاقة.',
  ),
  FlashCard(
    lesson: 'Arduino / MakerBoard',
    question: 'ماذا يعني GND في اللوحة؟',
    answer:
        'يعني الطرف الأرضي أو السالب الذي يساعد على إكمال الدارة الكهربائية.',
  ),
  FlashCard(
    lesson: 'Arduino / MakerBoard',
    question: 'كيف نربط الأسلاك في اللوحة؟',
    answer: 'نربطها في المنافذ الصحيحة بهدوء ونتأكد من اللون أو الرقم المناسب.',
  ),
  FlashCard(
    lesson: 'السلامة',
    question: 'هل يجب لمس الأسلاك بقوة؟',
    answer: 'لا، يجب التعامل مع الأسلاك والقطع الإلكترونية بلطف.',
  ),
  FlashCard(
    lesson: 'السلامة',
    question: 'هل نربط الأسلاك بدون فهم؟',
    answer: 'لا، يجب أن نعرف مكان كل سلك حتى لا نسبب خطأ في الدارة.',
  ),
  FlashCard(
    lesson: 'السلامة',
    question: 'ماذا نفعل قبل تغيير التوصيل؟',
    answer: 'نفصل الطاقة أو كابل USB أولاً قبل لمس الأسلاك.',
  ),
  FlashCard(
    lesson: 'السلامة',
    question: 'لماذا يجب إبعاد الماء عن اللوحة؟',
    answer: 'لأن الماء قد يفسد الإلكترونيات ويجعل المشروع غير آمن.',
  ),
  FlashCard(
    lesson: 'السلامة',
    question: 'ماذا نفعل إذا رأينا سلكاً مكشوفاً؟',
    answer: 'لا نلمسه ونخبر المعلم أو المؤطر مباشرة.',
  ),
];
