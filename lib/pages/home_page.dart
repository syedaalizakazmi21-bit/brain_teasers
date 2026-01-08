import 'package:flutter/material.dart';
import 'package:brain_teasers/pages/game_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double _difficultyValue = 0; // slider value (0 = easy, 1 = medium, 2 = hard)

  String get _difficultyText {
    if (_difficultyValue == 0) return 'Easy';
    if (_difficultyValue == 1) return 'Medium';
    return 'Hard';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "🧠 Brain Teasers",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 60),

              // 🔹 Difficulty label
              Text(
                "Select Difficulty: $_difficultyText",
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),

              // 🔹 Slider
              Slider(
                value: _difficultyValue,
                min: 0,
                max: 2,
                divisions: 2,
                label: _difficultyText,
                activeColor: const Color.fromARGB(255, 255, 77, 86),
                inactiveColor: const Color.fromARGB(255, 158, 158, 158),
                onChanged: (value) {
                  setState(() {
                    _difficultyValue = value;
                  });
                },
              ),

              const SizedBox(height: 50),

              // 🔹 Start Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                ),
                onPressed: () {
                  String difficulty = _difficultyText.toLowerCase();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GamePage(difficulty: difficulty),
                    ),
                  );
                },
                child: const Text(
                  "Start Quiz",
                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
