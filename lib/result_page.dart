import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final double bmiResult;

  const ResultScreen({super.key, required this.bmiResult});

  String getResultText() {
    if (bmiResult >= 25) {
      return "Overweight";
    } else if (bmiResult > 18.5) {
      return "Normal";
    } else {
      return "Underweight";
    }
  }

  String getInterpretation() {
    if (bmiResult >= 25) {
      return "You have a higher than normal body weight. Try to exercise more.";
    } else if (bmiResult > 18.5) {
      return "You have a normal body weight. Good job!";
    } else {
      return "You have lower than normal body weight. You can eat a bit more.";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0b0e21),
      appBar: AppBar(
        backgroundColor: const Color(0xff0b0e21),
        title: const Text(
          "BMI CALCULATOR",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Your result",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xff151527),
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      getResultText(),
                      style: TextStyle(
                        fontSize: 25,
                        color: bmiResult >= 25
                            ? Colors.red
                            : bmiResult >= 18.5
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      bmiResult.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 80,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      getInterpretation(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffffd93558),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  "RE - CALCULATE",
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
