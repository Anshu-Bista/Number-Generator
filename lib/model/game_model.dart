import 'dart:math';

class GameModel {
  final Random random = Random();

  int number1 = 0;
  int number2 = 0;

  int correct = 0;
  int incorrect = 0;
  int chances = 0;

  bool gameOver = false;

  void generateNumber() {
    //generate random number
    number1 = random.nextInt(100) + 1; //starts from 0
    number2 = random.nextInt(100) + 1;
  }

  GameModel() {
    generateNumber(); //generates number itself, numbers arent passed onto it
  }

  void checkAnswer(int selectedNumber) {
    //check the selected answer
    if (gameOver) {
      return;
    }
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
  }

  void resetGame() {
    //reset game
    correct = 0;
    incorrect = 0;
    chances = 0;
    gameOver = false;
    generateNumber();
  }
}
