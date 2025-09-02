import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';
import 'dice.dart';
import 'scorecard.dart';
import 'controls.dart';
import 'total_score.dart';

class Yahtzee extends StatelessWidget {
  const Yahtzee({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Yahtzee')),
      body: ChangeNotifierProvider(
        create: (_) => GameState(),
        child: const YahtzeeGame(),
      ),
    );
  }
}

class YahtzeeGame extends StatelessWidget {
  const YahtzeeGame({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = context.watch<GameState>();

    // Automatically show the game over dialog when the game ends
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (gameState.isGameOver) {
        _showEndGameDialog(context, gameState);
      }
    });

    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const ScoreDisplay(),
          const DiceDisplay(),
          const SizedBox(height: 20),
          const ScoreCardDisplay(),
          const SizedBox(height: 20),
          const GameControls(),
        ],
      ),
    );
  }

  void _showEndGameDialog(BuildContext context, GameState gameState) {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevents accidental dismissal
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Game Over'),
          content: Text('Your final score: ${gameState.totalScore}'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                gameState.resetGame();
              },
              child: const Text('Restart'),
            ),
          ],
        );
      },
    );
  }
}
