import 'package:material_ui/material_ui.dart';
import 'package:number_generator/model/game_model.dart';
import 'package:number_generator/widgets/button_widget.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final GameModel game = GameModel();

  void checkAnswer(int selectedNumber) {
    setState(() {
      game.checkAnswer(selectedNumber);
    });
  }

  void resetGame() {
    setState(() {
      game.resetGame();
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
                text: "${game.number1}",
                onPressed: () {
                  checkAnswer(game.number1);
                },
                fontSize: 30,
                width: 130,
                height: 50,
              ),
              SizedBox(width: 20),
              MyButtonWidget(
                text: "${game.number2}",
                onPressed: () {
                  checkAnswer(game.number2);
                },
                fontSize: 30,
                width: 130,
                height: 50,
              ),
            ],
          ),
          SizedBox(height: 50),

          Text(
            "Correct: ${game.correct}",
            style: TextStyle(fontSize: 18, color: Colors.green),
          ),
          Text(
            "Incorrect: ${game.incorrect}",
            style: TextStyle(fontSize: 18, color: Colors.red),
          ),
          Text(
            "Chances: ${game.chances}",
            style: TextStyle(fontSize: 18, color: Colors.blue),
          ),

          SizedBox(height: 50),

          if (game.gameOver)
            Text(
              game.correct > game.incorrect ? "YOU WIN!" : "YOU LOSE!",
              style: TextStyle(
                fontSize: 25,
                fontWeight: .bold,
                color: game.correct > game.incorrect
                    ? Colors.green
                    : Colors.red,
              ),
            ),

          SizedBox(height: 50),

          MyButtonWidget(text: "Reset", onPressed: resetGame),
        ],
      ),
    );
  }
}
