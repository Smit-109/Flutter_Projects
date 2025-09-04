import 'package:flutter/material.dart';

void main() {
  runApp(const MatchWordApp());
}

class MatchWordApp extends StatelessWidget {
  const MatchWordApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Match Image & Word",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.deepPurpleAccent,
        scaffoldBackgroundColor: const Color(0xFF121224),
        fontFamily: 'Montserrat',
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
          titleLarge: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 4,
          ),
        ),
      ),
      home: const MatchGamePage(),
    );
  }
}

class MatchGamePage extends StatefulWidget {
  const MatchGamePage({super.key});

  @override
  State<MatchGamePage> createState() => _MatchGamePageState();
}

class _MatchGamePageState extends State<MatchGamePage> {
  final List<Map<String, dynamic>> questions = [
    {
      "image": "assets/images/apple.jpg",
      "answer": "Apple",
      "options": ["Apple", "Ball", "Cat"]
    },
    {
      "image": "assets/images/ball.jpg",
      "answer": "Ball",
      "options": ["Dog", "Ball", "Fish"]
    },
    {
      "image": "assets/images/cat.jpg",
      "answer": "Cat",
      "options": ["Cat", "Rat", "Sun"]
    },
  ];

  int currentIndex = 0;
  String feedbackMessage = "";

  void checkAnswer(String selected) {
    String correct = questions[currentIndex]["answer"];
    setState(() {
      if (selected == correct) {
        feedbackMessage = "Correct!";
      } else {
        feedbackMessage = "Try Again!";
      }
    });
  }

  void nextQuestion() {
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        feedbackMessage = "";
      });
    } else {
      setState(() {
        feedbackMessage = "Game Completed!";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var question = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Match Image & Word"),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 6,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurpleAccent.withOpacity(0.6),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      )
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      question["image"],
                      height: 220,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Column(
              children: question["options"].map<Widget>((option) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ElevatedButton(
                    onPressed: () => checkAnswer(option),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurpleAccent,
                    ),
                    child: Text(option),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 25),
            Text(
              feedbackMessage,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: feedbackMessage == "Correct!"
                    ? Colors.greenAccent
                    : (feedbackMessage == "Try Again!" ? Colors.redAccent : Colors.white),
                shadows: const [
                  Shadow(
                    color: Colors.black54,
                    blurRadius: 3,
                    offset: Offset(1, 1),
                  )
                ],
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: nextQuestion,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.tealAccent.shade700,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 6,
              ),
              child: const Text(
                "Next",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }
}
