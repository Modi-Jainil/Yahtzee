import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';

class ScoreDisplay extends StatelessWidget {
  const ScoreDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final totalScore = context.watch<GameState>().totalScore;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Text(
        'Total Score: $totalScore',
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}
