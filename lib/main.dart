import 'package:flutter/material.dart';
import 'package:mind_ease_project/splash_screen.dart';
import 'disorders_list.dart';
import 'login_screen.dart';
import 'home_screen.dart';
import 'disorder_det.dart';
import 'exercise_details.dart';
import 'exercises_screen.dart';
import 'quiz_screen.dart';
import 'quizRes_screen.dart';
import 'package:google_fonts/google_fonts.dart';


void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl, child: child!);
      },
      debugShowCheckedModeBanner: false,
      title: "MindEase App",
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: GoogleFonts.cairoTextTheme(),       ),
      home:   SplashScreen(),
      routes: {
         "/home": (context) => HomeScreen(),
         "/disorders": (context) => DisordersScreen(),
         "/details": (context) => DetailsScreen(),
         "/login": (context) => LoginScreen(),
         "/exercises": (context) => ExercisesScreen(),
          "/exerciseDetails": (context) => ExerciseDetailsScreen(),
          "/quiz": (context) => QuizScreen(),
         "/quizRes": (context) => QuizResult(),



       },
    );
  }
}