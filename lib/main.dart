import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qui_app/screens/quiz_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scored Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // 🎨 Use Google Fonts for a modern look
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0066FF), // Deep blue accent
          brightness: Brightness.light,
        ),
        useMaterial3: true, // Modern UI elements
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 3,
          ),
        ),
      ),
      home: const QuizPage(),
    );
  }
}
