import 'package:flutter/material.dart';
import 'pages/habit_hero_page.dart';

void main() {
  runApp( HabitHeroApp());
}

class HabitHeroApp extends StatelessWidget {
  const HabitHeroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Odatlar Qahramoni',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home:  HabitHeroPage(),
    );
  }
}