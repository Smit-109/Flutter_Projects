import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const EMICalculatorApp());
}

class EMICalculatorApp extends StatelessWidget {
  const EMICalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EMI Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.deepPurpleAccent,
        scaffoldBackgroundColor: const Color(0xFF1E1E2C),
        fontFamily: 'Montserrat',
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.deepPurple.withOpacity(0.2),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          labelStyle: const TextStyle(color: Colors.white70),
          hintStyle: const TextStyle(color: Colors.white54),
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurpleAccent,
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 6,
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
          titleLarge: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
          headlineSmall: TextStyle(
            color: Colors.tealAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const EMICalculatorScreen(),
    );
  }
}

class EMICalculatorScreen extends StatefulWidget {
  const EMICalculatorScreen({super.key});

  @override
  _EMICalculatorScreenState createState() => _EMICalculatorScreenState();
}

class _EMICalculatorScreenState extends State<EMICalculatorScreen> {
  final TextEditingController _principalController = TextEditingController();
  final TextEditingController _rateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  double _emiResult = 0.0;

  void _calculateEMI() {
    double principal = double.tryParse(_principalController.text) ?? 0;
    double rate = double.tryParse(_rateController.text) ?? 0;
    double time = double.tryParse(_timeController.text) ?? 0;

    if (principal <= 0 || rate <= 0 || time <= 0) {
      setState(() {
        _emiResult = 0.0;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid positive numbers')),
      );
      return;
    }

    double monthlyRate = rate / 12 / 100;
    double months = time * 12;

    double emi = (principal * monthlyRate * pow(1 + monthlyRate, months)) /
        (pow(1 + monthlyRate, months) - 1);

    setState(() {
      _emiResult = emi.isNaN || emi.isInfinite ? 0.0 : emi;
    });
  }

  void _setLoanRate(double rate) {
    setState(() {
      _rateController.text = rate.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("EMI Calculator"),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 6,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _principalController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Loan Amount (₹)",
                  hintText: "Enter loan amount",
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _rateController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Interest Rate (%)",
                  hintText: "Annual interest rate",
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _timeController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Time Period (Years)",
                  hintText: "Loan duration in years",
                ),
              ),
              const SizedBox(height: 30),

              Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  ElevatedButton(
                    onPressed: () => _setLoanRate(8),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple.shade700,
                      minimumSize: const Size(150, 50),
                    ),
                    child: const Text("Home Loan (8%)"),
                  ),
                  ElevatedButton(
                    onPressed: () => _setLoanRate(9),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo.shade700,
                      minimumSize: const Size(150, 50),
                    ),
                    child: const Text("Car Loan (9%)"),
                  ),
                  ElevatedButton(
                    onPressed: () => _setLoanRate(6),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal.shade700,
                      minimumSize: const Size(150, 50),
                    ),
                    child: const Text("Business Loan (6%)"),
                  ),
                  ElevatedButton(
                    onPressed: () => _setLoanRate(10),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange.shade700,
                      minimumSize: const Size(150, 50),
                    ),
                    child: const Text("Education Loan (10%)"),
                  ),
                ],
              ),

              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _calculateEMI,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 8,
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14, horizontal: 30),
                  child: Text("Calculate EMI"),
                ),
              ),
              const SizedBox(height: 40),
              Text(
                _emiResult > 0
                    ? "Your Monthly EMI is: ₹ ${_emiResult.toStringAsFixed(2)}"
                    : "Enter values and calculate EMI",
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
