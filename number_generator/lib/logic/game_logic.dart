import 'dart:math';

class GameLogic {
  static const int totalRounds = 10;
  static const int minNumber = 1;
  static const int maxNumber = 100;

  final Random _random = Random();

  late int current;
  int? next;
  int round = 0;
  int correct = 0;
  int incorrect = 0;
  bool? lastGuessCorrect;

  GameLogic() {
    reset();
  }
  int _randomNumber() => minNumber + _random.nextInt(maxNumber - minNumber + 1);
  bool get isGameOver => round >= totalRounds;
  bool get awaitingNext => next != null;
  bool get won => correct > incorrect;

  void guess({required bool higher}) {
    int newNumber;
    do {
      newNumber = _randomNumber();
    } while (newNumber == current);
    final bool wasCorrect = higher == (newNumber > current);
    next = newNumber;
    lastGuessCorrect = wasCorrect;
    round++;
    if (wasCorrect) {
      correct++;
    } else {
      incorrect++;
    }
  }
  void nextRound() {
    current = next!;
    next = null;
    lastGuessCorrect = null;
  }
  void reset() {
    current = _randomNumber();
    next = null;
    round = 0;
    correct = 0;
    incorrect = 0;
    lastGuessCorrect = null;
  }
}
