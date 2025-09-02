import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';
import '../models/scorecard.dart';

class ScoreCardDisplay extends StatelessWidget {
  const ScoreCardDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = context.watch<GameState>();

    return Column(
      children: ScoreCategory.values.map((category) {
        final score = gameState.scoreCard[category];

        return ListTile(
          title: Text(category.name),
          trailing: Text(score?.toString() ?? '-'),
          onTap:
              score == null ? () => gameState.selectCategory(category) : null,
        );
      }).toList(),
    );
  }
}
