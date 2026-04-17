import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../widgets/number_ball.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.read<GameProvider>(); // ✅ optimized

    final winning = [...game.winningNumbers]..sort();
    final selected = [...game.selectedNumbers]..sort();
    final matchSet = winning.toSet();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Latest Results',
          style: TextStyle(color: Colors.black87),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Divider(),
            const SizedBox(height: 10),

            _buildSectionTitle('Winning Numbers'),
            const SizedBox(height: 14),
            _buildNumberRow(winning),

            const SizedBox(height: 10),

            Text(
              DateTime.now().toString().split(' ')[0],
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 24),

            _buildSectionTitle('Your Numbers'),
            const SizedBox(height: 14),

            _buildNumberRow(
              selected,
              highlightSet: matchSet,
            ),

            const SizedBox(height: 10),
            const Divider(),

            const SizedBox(height: 30),

            
            Selector<GameProvider, bool>(
              selector: (_, g) => g.isWinner,
              builder: (_, won, _) {
                return Column(
                  children: [
                    _buildResultBadge(won),
                    const SizedBox(height: 12),
                    Text(
                      won
                          ? 'Congratulations! You Win!'
                          : 'Better luck next time!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: won ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(


                style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
              textStyle: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontStyle: FontStyle.normal,
              ),
              
            ),

                onPressed: () {
                  context.read<GameProvider>().resetGame();
                  Navigator.pop(context); // ✅ clean navigation
                },
                child: const Text('Play Again'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 17,
      ),
    );
  }

  
  Widget _buildNumberRow(
    List<int> numbers, {
    Set<int>? highlightSet,
  }) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      children: numbers.map((n) {
        final matched = highlightSet != null && highlightSet.contains(n);

        return NumberBall(
          number: n,
          isGold: highlightSet == null ? false : matched,
          isOutline: highlightSet != null && !matched,
          size: 50,
        );
      }).toList(),
    );
  }

  Widget _buildResultBadge(bool won) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: won ? Colors.green : Colors.red,
      ),
      child: Icon(
        won ? Icons.check : Icons.close,
        color: Colors.white,
      ),
    );
  }
}
