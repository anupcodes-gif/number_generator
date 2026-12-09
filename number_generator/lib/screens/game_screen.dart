import 'package:material_ui/material_ui.dart';

import '../logic/game_logic.dart';
import '../widgets/number_box.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final GameLogic _game = GameLogic();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Number Generator'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Text(
                'Round ${_game.isGameOver ? GameLogic.totalRounds : _game.round + 1}'
                ' of ${GameLogic.totalRounds}',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                _game.isGameOver
                    ? 'Game over'
                    : 'Will the new number be higher or lower?',
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 28),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  NumberBox(
                    value: '${_game.current}',
                    width: 100,
                    height: 120,
                    fontSize: 36,
                  ),
                  NumberBox(
                    value: _game.next?.toString() ?? '?',
                    width: 140,
                    height: 170,
                    fontSize: 52,
                    highlight: _game.lastGuessCorrect,
                  ),
                ],
              ),
              const SizedBox(height: 16),

              SizedBox(
                height: 28,
                child: _game.lastGuessCorrect == null
                    ? null
                    : Text(
                        _game.lastGuessCorrect! ? 'Correct!' : 'Incorrect',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: _game.lastGuessCorrect!
                              ? Colors.green.shade700
                              : Colors.red.shade700,
                        ),
                      ),
              ),
              const SizedBox(height: 16),

              Text('Result', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Correct : ${_game.correct}',
                style: theme.textTheme.titleMedium,
              ),
              Text(
                'Incorrect : ${_game.incorrect}',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 16),

              if (_game.isGameOver)
                Text(
                  _game.won ? 'You Won!' : 'You Lose',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: _game.won
                        ? Colors.green.shade700
                        : Colors.red.shade700,
                  ),
                ),

              const Spacer(),
              _buildButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButtons() {
    if (_game.isGameOver) {
      return SizedBox(
        width: double.infinity,
        child: FilledButton(
          onPressed: () => setState(_game.reset),
          child: const Text('Play again'),
        ),
      );
    }

    if (_game.awaitingNext) {
      return SizedBox(
        width: double.infinity,
        child: FilledButton(
          onPressed: () => setState(_game.nextRound),
          child: const Text('Next round'),
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          child: FilledButton.tonal(
            onPressed: () => setState(() => _game.guess(higher: false)),
            child: const Text('Lower'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: FilledButton(
            onPressed: () => setState(() => _game.guess(higher: true)),
            child: const Text('Higher'),
          ),
        ),
      ],
    );
  }
}
