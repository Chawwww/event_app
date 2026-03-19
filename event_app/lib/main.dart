import 'package:flutter/material.dart';
import 'screens/input_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(EventPlannerApp());
}

class EventPlannerApp extends StatelessWidget {
  EventPlannerApp({super.key});

  final model = FirebaseAI.googleAI().generativeModel(
    model: 'gemini-2.5-flash-lite',
    generationConfig: GenerationConfig(temperature: 0.7),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Event Planner',
      home: const InputScreen(title: 'EVENT PLANNER'),
    );
  }

}

