import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';

class GameControls extends StatelessWidget {
  const GameControls({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = context.watch<GameState>();

    return Column(
      mainAxisSize: MainAxisSize.min, // Prevents overflow
      children: [
        ElevatedButton(
          onPressed: gameState.canRoll ? gameState.rollDice : null,
          child: const Text('Roll Dice'),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: gameState.isGameOver
              ? null
              : () => _showEndGameDialog(context, gameState),
          child: const Text('End Game'),
        ),
      ],
    );
  }

  void _showEndGameDialog(BuildContext context, GameState gameState) {
    showDialog(
      context: context,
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
