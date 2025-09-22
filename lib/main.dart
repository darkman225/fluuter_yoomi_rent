import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_yoomi_rent/feature/onboarding/presentation/page/view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Empêcher la rotation et forcer en portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YOOMI  Rent',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
      ),
      home: OnboardingPage(),
    );
  }
}
