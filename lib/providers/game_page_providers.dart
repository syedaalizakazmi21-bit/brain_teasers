import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class GamePageProvider extends ChangeNotifier {
  final Dio _dio = Dio();
  final int _maxQuestions = 10;
  int _score = 0;
  int get score => _score;

  List? questions;
  int _currentQuestionCount = 0;
  int get currentIndex => _currentQuestionCount;
  final String difficulty;

  final BuildContext context;
  GamePageProvider({required this.context, required this.difficulty}) {
    _dio.options.baseUrl = 'https://opentdb.com/api.php';
    _getQuestionsFromAPI();
  }

  Future<void> _getQuestionsFromAPI() async {
    var _response = await _dio.get(
      '',
      queryParameters: {
        'amount': 10,
        'type': 'boolean',
        'difficulty': difficulty,
      },
    );

    var _data = _response.data;
    questions = _data["results"];
    notifyListeners();
  }

  String getCurrentQuestionText() {
    if (questions == null ||
        questions!.isEmpty ||
        questions![_currentQuestionCount]["question"] == null) {
      return "";
    }
    return questions![_currentQuestionCount]["question"];
  }

  void answerQuestion(String _answer) async {
    bool isCorrect =
        questions![_currentQuestionCount]["correct_answer"] == _answer;
    if (isCorrect) {
      _score++;
    }
    _currentQuestionCount++;

    showDialog(
      context: context,
      builder: (BuildContext _context) {
        return AlertDialog(
          backgroundColor: isCorrect ? Colors.green : Colors.red,
          title: Icon(
            isCorrect ? Icons.check_circle : Icons.cancel_sharp,
            color: Colors.white,
            size: 60,
          ),
        );
      },
    );
    await Future.delayed(const Duration(seconds: 1));
    Navigator.pop(context);
    if (_currentQuestionCount == _maxQuestions) {
      endGame();
    } else {
      notifyListeners();
    }
  }

  Future<void> endGame() async {
    showDialog(
      context: context,
      builder: (BuildContext _context) {
        return AlertDialog(
          backgroundColor: Colors.blue,

          title: const Text(
            "EndGame",
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            "Score: $_score / $_maxQuestions",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
    );

    await Future.delayed(Duration(seconds: 15));
    Navigator.pop(context); //close Dialogue
    Navigator.pop(context); //go back to HomePage
    _currentQuestionCount = 0;
    _score = 0;
  }
}
