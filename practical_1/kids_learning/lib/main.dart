import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(const KidsLearningApp());
}

class KidsLearningApp extends StatelessWidget {
  const KidsLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Kids Learning",
      theme: ThemeData(
        // Use a dark theme base
        brightness: Brightness.dark,
        primaryColor: Colors.deepOrangeAccent,
        scaffoldBackgroundColor: const Color(0xFF0D1B2A), // Dark navy blue
        fontFamily: 'Montserrat', // Modern font (optional)
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Body background set via Theme's scaffoldBackgroundColor
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60.0),
        child: AppBar(
          centerTitle: true,
          title: const Text(
            "Learn Letters & Numbers",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
          backgroundColor: Colors.deepOrangeAccent,
          elevation: 6,
          shadowColor: Colors.deepOrange.shade700,
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(12),
        child: GridView.count(
          crossAxisCount: 4, // Slightly fewer cards per row for bigger cards
          childAspectRatio: 1,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            ...['a', 'b', 'c', 'd', 'e'].map(
              (letter) => LearningCard(
                text: letter.toUpperCase(),
                gradientColors: [
                  Colors.orange.shade400,
                  Colors.deepOrange.shade700,
                ],
              ),
            ),
            ...['1', '2', '3', '4', '5'].map(
              (digit) => LearningCard(
                text: digit,
                gradientColors: [
                  Colors.blue.shade400,
                  Colors.blue.shade700,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LearningCard extends StatelessWidget {
  final String text;
  final List<Color> gradientColors;
  final FlutterTts flutterTts = FlutterTts();

  LearningCard({
    super.key,
    required this.text,
    required this.gradientColors,
  });

  void _speak() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _speak,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: gradientColors.last.withOpacity(0.6),
              blurRadius: 8,
              offset: const Offset(4, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  blurRadius: 4,
                  color: Colors.black38,
                  offset: Offset(2, 2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
