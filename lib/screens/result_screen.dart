import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../widgets/number_ball.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.read<GameProvider>();

    // ✅ safe: apply winnings ONCE after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      game.applyWinnings();
    });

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

            const Text(
              'Winning Numbers',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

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

            const Text(
              'Your Numbers',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 14),

            _buildNumberRow(
              selected,
              highlightSet: matchSet,
            ),

            const SizedBox(height: 30),
            const Divider(),

            _buildResultBadge(game.isWinner),

            //const Divider(),
            const SizedBox(height: 12),

            Text(
              game.isWinner
                  ? 'Congratulations! You Win!'
                  : 'Better luck next time!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: game.isWinner ? Colors.green : Colors.red,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Matches: ${game.matchCount}',
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 8),

            Text(
              game.prizeAmount > 0
                  ? 'You won \$${game.prizeAmount}!'
                  : 'No prize this time',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color:
                    game.prizeAmount > 0 ? Colors.green : Colors.grey,
              ),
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
                fontSize: 20,
                fontStyle: FontStyle.normal,
              ),
              
            ),
                onPressed: () {
                  context.read<GameProvider>().resetGame();
                  Navigator.pop(context);
                },
                child: const Text('Play Again'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── FIXED: Wrap instead of Row (no overflow)
  Widget _buildNumberRow(List<int> numbers, {Set<int>? highlightSet}) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: numbers.map((n) {
        final matched =
            highlightSet != null && highlightSet.contains(n);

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
