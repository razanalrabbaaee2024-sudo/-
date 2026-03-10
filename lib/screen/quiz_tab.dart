import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class QuizTab extends StatefulWidget {
  const QuizTab({super.key});

  @override
  State<QuizTab> createState() => _QuizTabState();
}

class _QuizTabState extends State<QuizTab> {
  final AudioPlayer player = AudioPlayer();
  int currentQuestion = 0;
  int? selectedIndex;
  int score = 0;
  bool quizFinished = false;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "أي من المعالم التالية تعتبر من عجائب الدنيا السبع الجديدة؟",
      "options": ["قلعة عجلون", "البتراء", "المدرج الروماني", "قصر عمرة"],
      "correct": 1,
    },
    {
      "question": "ما هي المدينة التي تُلقب بـ 'مدينة الألف عمود'؟",
      "options": ["عمان", "السلط", "جرش", "إربد"],
      "correct": 2,
    },
    {
      "question": "أين توجد أكبر قلعة صليبية في الأردن؟",
      "options": ["الكرك", "العقبة", "الشوبك", "الأزرق"],
      "correct": 0,
    },
    {
      "question": "ما هي أكبر محمية طبيعية في الأردن؟",
      "options": ["محمية الموجب", "محمية ضانا", "محمية عجلون", "محمية الشومري"],
      "correct": 1,
    },
    {
      "question": "أين يقع متحف السيارات الملكي؟",
      "options": ["الزرقاء", "العقبة", "عمان", "مادبا"],
      "correct": 2,
    },
  ];

  void answerQuestion(int index) async {
    if (quizFinished || selectedIndex != null) return;

    setState(() {
      selectedIndex = index;
    });

    bool isCorrect = index == questions[currentQuestion]["correct"];
    if (isCorrect) score++;

    // تشغيل الصوت من المسار: assets/audio/correct.mp3
    try {
      await player.stop(); // إيقاف أي صوت شغال حالياً قبل البدء
      await player.play(AssetSource('audio/correct.mp3'));
    } catch (e) {
      debugPrint("خطأ في تشغيل الصوت: $e");
    }

    await Future.delayed(const Duration(milliseconds: 1000));

    if (!mounted) return;

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedIndex = null;
      });
    } else {
      setState(() {
        quizFinished = true;
      });

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text("انتهى الاختبار!", textAlign: TextAlign.center),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.emoji_events, color: Colors.amber, size: 60),
              const SizedBox(height: 10),
              Text(
                "درجتك هي $score من ${questions.length}",
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
          actions: [
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  restartQuiz();
                },
                child: const Text("أعد الاختبار"),
              ),
            ),
          ],
        ),
      );
    }
  }

  void restartQuiz() {
    setState(() {
      currentQuestion = 0;
      selectedIndex = null;
      score = 0;
      quizFinished = false;
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var q = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: const Text("اختبار سياحي"),
        centerTitle: true,
        backgroundColor: Colors.brown,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade300, Colors.red.shade800],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "السؤال ${currentQuestion + 1} من ${questions.length}",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  q['question'],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 30),
              ...List.generate(q['options'].length, (i) {
                Color cardColor = Colors.white.withOpacity(0.2);
                if (selectedIndex != null) {
                  if (i == q['correct']) {
                    cardColor = Colors.green.withOpacity(0.7);
                  } else if (i == selectedIndex) {
                    cardColor = Colors.red.withOpacity(0.7);
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    elevation: 4,
                    color: cardColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      title: Text(
                        q['options'][i],
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      onTap: () => answerQuestion(i),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
