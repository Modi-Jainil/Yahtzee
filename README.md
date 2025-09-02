# [Yahtzee](https://en.wikipedia.org/wiki/Yahtzee)

## Overview

This project is a **single-player Yahtzee game** implemented in Flutter.  
Players roll five dice up to three times per turn to achieve various scoring combinations. The game ends when all 13 scorecard categories have been used.

## Features

- Roll up to 3 times per turn with 5 dice.
- Hold and unhold dice between rolls.
- Score your dice in 13 different categories.
- Display of current turn, held dice, and total score.
- Automatic detection of game end and display of final score.
- Reset game after final score dismissal.
- Modular UI design with separate widgets for the game container, dice display, and scorecard display.
- Complete state management using `provider` and `ChangeNotifier`.

## Implementation Details

- **Dice, ScoreCategory, Scorecard Classes:** Provided model classes to handle game logic.
- **State Management:** Uses `provider` to manage game state.
- **UI Layout:** Modularized widgets in `lib/views`; app logic in `lib/models`.
- **External Packages:** `provider` for state management, `collection` for utility functions.

## How to Play

1. Roll the dice by pressing the "Roll" button.
2. Toggle held dice by tapping on them.
3. Select a score category to end your turn.
4. Repeat until all score categories are used.
5. View final score in a dialog and dismiss to reset the game.
