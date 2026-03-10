import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // مهم للتحكم بالاتجاه
import 'screen/main_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized(); // مهم قبل SystemChrome

  // السماح بالتدوير لكل الاتجاهات
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]).then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tourism App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainShell(),
    );
  }
}
