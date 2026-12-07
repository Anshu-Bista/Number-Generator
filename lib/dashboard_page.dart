import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:number_generator/widgets/button_widget.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final Random random = Random();

  int number1 = 0;
  int number2 = 0;

  int correct = 0;
  int incorrect = 0;
  int chances = 0;

  bool gameOver = false;

  @override
  void initState() {
    super.initState();
    generateNumber();
  }

  void generateNumber() {
    number1 = random.nextInt(100) + 1;
    number2 = random.nextInt(100) + 1;
  }

  void checkAnswer(int selectedNumber) {
    if (gameOver) {
      return;
    }
    setState(() {
      if (selectedNumber == max(number1, number2)) {
        correct++;
      } else {
        incorrect++;
      }
      chances++;
      if (chances == 10) {
        gameOver = true;
      } else {
        generateNumber();
      }
    });
  }

  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      chances = 0;
      gameOver = false;
      generateNumber();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Click the greater number to win.")),
      body: Column(
        children: [
          SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyButtonWidget(
                text: "$number1",
                onPressed: () {
                  checkAnswer(number1);
                },
                fontSize: 30,
                width: 130,
                height: 50,
              ),
              SizedBox(width: 20),
              MyButtonWidget(
                text: "$number2",
                onPressed: () {
                  checkAnswer(number2);
                },
                fontSize: 30,
                width: 130,
                height: 50,
              ),
            ],
          ),
          SizedBox(height: 50),

          Text(
            "Correct: $correct",
            style: TextStyle(fontSize: 18, color: Colors.green),
          ),
          Text(
            "Incorrect: $incorrect",
            style: TextStyle(fontSize: 18, color: Colors.red),
          ),
          Text(
            "Chances: $chances",
            style: TextStyle(fontSize: 18, color: Colors.blue),
          ),

          SizedBox(height: 50),

          if (gameOver)
            Text(
              correct > incorrect ? "YOU WIN!" : "YOU LOSE!",
              style: TextStyle(
                fontSize: 25,
                fontWeight: .bold,
                color: correct > incorrect ? Colors.green : Colors.red,
              ),
            ),

          SizedBox(height: 50),

          MyButtonWidget(text: "Reset", onPressed: resetGame),
        ],
      ),
    );
  }
}
