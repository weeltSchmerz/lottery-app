// screens/result_screen.dart
// Shows winning numbers, user's numbers, win/lose verdict, Play Again button

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../widgets/number_ball.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameProvider>();
    final bool won = game.isWinner;

    // Sort both lists for a clean display
    final List<int> winning = List<int>.from(game.winningNumbers)..sort();
    final List<int> selected = List<int>.from(game.selectedNumbers)..sort();

    // Which of the user's numbers match the winning numbers
    final Set<int> matchSet = Set<int>.from(winning);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left,
              color: Colors.black87, size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Latest Results',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 19,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // ── Winning Numbers ────────────────────────────────────────────
            _buildSectionTitle('Winning Numbers'),
            const SizedBox(height: 14),
            _buildNumberRow(winning, highlightSet: null, isGold: false),

            const SizedBox(height: 8),

            // Date stamp
            const Text(
              'April 15, 2024',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),

            const SizedBox(height: 24),
            const Divider(color: Color(0xFFEEEEEE), thickness: 1),
            const SizedBox(height: 24),

            // ── Your Numbers ───────────────────────────────────────────────
            _buildSectionTitle('Your Numbers'),
            const SizedBox(height: 14),
            // Highlight matched numbers in gold; unmatched in grey outline
            _buildNumberRow(selected, highlightSet: matchSet, isGold: true),

            const SizedBox(height: 32),

            // ── Win / Lose Result ──────────────────────────────────────────
            _buildResultBadge(won),

            const SizedBox(height: 12),

            Text(
              won ? 'Congratulations! You Win!' : 'Better luck next time!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: won ? const Color(0xFF2E7D32) : const Color(0xFFC62828),
              ),
            ),

            const SizedBox(height: 36),

            // ── Play Again Button ──────────────────────────────────────────
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () {
                  // Reset game state and go back to Home
                  game.resetGame();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Play Again',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ── Helper Widgets ──────────────────────────────────────────────────────────

  Widget _buildSectionTitle(String text) {
    return Align(
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: Colors.black87,
        ),
      ),
    );
  }

  /// Renders a row of 5 number balls
  /// If highlightSet is provided, balls in that set get gold; others get grey
  Widget _buildNumberRow(
    List<int> numbers, {
    required Set<int>? highlightSet,
    required bool isGold,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: numbers.map((n) {
        // For "Your Numbers": gold if matched, grey-outline if not
        final bool matched = highlightSet != null && highlightSet.contains(n);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: NumberBall(
            number: n,
            isGold: highlightSet == null ? isGold : matched,
            isOutline: highlightSet != null && !matched,
            size: 52,
          ),
        );
      }).toList(),
    );
  }

  /// Green check (win) or red X (lose) icon
  Widget _buildResultBadge(bool won) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: won ? const Color(0xFF43A047) : const Color(0xFFE53935),
        boxShadow: [
          BoxShadow(
            color: (won ? const Color(0xFF43A047) : const Color(0xFFE53935))
                .withOpacity(0.35),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Icon(
        won ? Icons.check_rounded : Icons.close_rounded,
        color: Colors.white,
        size: 34,
      ),
    );
  }
}
