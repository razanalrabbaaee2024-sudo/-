import 'package:flutter/material.dart';
import 'home_tab.dart';
import 'sarcher_tab.dart';
import 'video_screen.dart';
import 'quiz_tab.dart';
import 'rating_tab.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = const [
      HomeTab(), // الصفحة الرئيسية
      SarcherTab(), // الأماكن السياحية
      VideoScreen(), // الفيديو
      QuizTab(), // الاختبار
      RatingTab(), // التقييم
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index], // عرض الصفحة الحالية
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue.shade700,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => index = i), // تغيير الصفحة عند الضغط
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
          BottomNavigationBarItem(
              icon: Icon(Icons.location_on), label: "أماكن"),
          BottomNavigationBarItem(
              icon: Icon(Icons.play_circle), label: "فيديو"),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: "اختبار"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "تقييم"),
        ],
      ),
    );
  }
}
