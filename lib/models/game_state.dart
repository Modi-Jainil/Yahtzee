import 'package:flutter/material.dart';
import 'dice.dart';
import 'scorecard.dart';

class GameState extends ChangeNotifier {
  final Dice dice = Dice(5);
  final ScoreCard scoreCard = ScoreCard();
  int rollCount = 0;

  bool get canRoll => rollCount < 3;
  bool get isGameOver => scoreCard.completed;
  int get totalScore => scoreCard.total;

  void rollDice() {
    if (canRoll) {
      dice.roll();
      rollCount++;
      notifyListeners();
    }
  }

  void toggleHold(int index) {
    dice.toggleHold(index);
    notifyListeners();
  }

  void selectCategory(ScoreCategory category) {
    if (scoreCard[category] == null) {
      scoreCard.registerScore(category, dice.values);
      _resetTurn();
      notifyListeners();
    }
  }

  void _resetTurn() {
    dice.clear();
    rollCount = 0;
  }

  void resetGame() {
    dice.clear();
    scoreCard.clear();
    rollCount = 0;
    notifyListeners();
  }
}
