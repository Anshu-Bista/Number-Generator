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
          Row(
            children: [
              MyButtonWidget(
                text: "$number1",
                onPressed: () {
                  checkAnswer(number1);
                },
              ),
              SizedBox(width: 20),
              MyButtonWidget(
                text: "$number2",
                onPressed: () {
                  checkAnswer(number2);
                },
              ),
            ],
          ),

          Text("Correct: $correct"),
          Text("Incorrect: $incorrect"),
          Text("Chances: $chances"),

          if (gameOver) Text(correct > incorrect ? "YOU WIN!" : "YOU LOSE"),

          MyButtonWidget(text: "Reset", onPressed: resetGame),
        ],
      ),
    );
  }
}
