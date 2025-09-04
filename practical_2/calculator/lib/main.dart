import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

int add(int a, int b) => a + b;
int subtract(int a, int b) => a - b;
int multiply(int a, int b) => a * b;
String divide(int a, int b) {
  if (b == 0) return "Cannot divide by zero!";
  return (a / b).toStringAsFixed(2);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Kids Calculator",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.deepPurpleAccent,
        scaffoldBackgroundColor: const Color(0xFF1E1E2C),
        fontFamily: 'Montserrat', // Optional custom font
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
          titleLarge: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(140, 50),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 5,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.deepPurple.shade700,
          labelStyle: const TextStyle(color: Colors.white70),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();
  String _result = "";

  void _calculate(String operation) {
    final int? num1 = int.tryParse(_num1Controller.text);
    final int? num2 = int.tryParse(_num2Controller.text);

    if (num1 == null || num2 == null) {
      setState(() {
        _result = "Please enter valid numbers!";
      });
      return;
    }

    String answer;
    switch (operation) {
      case "add":
        answer = add(num1, num2).toString();
        break;
      case "subtract":
        answer = subtract(num1, num2).toString();
        break;
      case "multiply":
        answer = multiply(num1, num2).toString();
        break;
      case "divide":
        answer = divide(num1, num2);
        break;
      default:
        answer = "Unknown operation!";
    }

    setState(() {
      _result = "Answer: $answer";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kids Calculator"),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 6,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Learn Math Easily!",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurpleAccent,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: _num1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter first number",
                prefixIcon: Icon(Icons.numbers, color: Colors.white70),
              ),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter second number",
                prefixIcon: Icon(Icons.numbers, color: Colors.white70),
              ),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 30),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _calculate("add"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.tealAccent.shade700),
                  child: const Text("Add"),
                ),
                ElevatedButton(
                  onPressed: () => _calculate("subtract"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent.shade700),
                  child: const Text("Subtract"),
                ),
                ElevatedButton(
                  onPressed: () => _calculate("multiply"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent.shade700),
                  child: const Text("Multiply"),
                ),
                ElevatedButton(
                  onPressed: () => _calculate("divide"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent.shade700),
                  child: const Text("Divide"),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Text(
              _result,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white70,
                shadows: [
                  Shadow(
                    color: Colors.black54,
                    blurRadius: 4,
                    offset: Offset(2, 2),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
