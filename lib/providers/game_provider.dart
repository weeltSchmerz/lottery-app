// providers/game_provider.dart
// All game state: selected numbers, winning numbers, wallet, reset

import 'dart:math';
import 'package:flutter/foundation.dart';

class GameProvider extends ChangeNotifier {
  // ── State ──────────────────────────────────────────────────────────────────

  /// Numbers the user tapped in the grid (max 5)
  final List<int> _selectedNumbers = [];

  /// Randomly generated winning numbers (shown on Results screen)
  List<int> _winningNumbers = [];

  /// Hardcoded wallet balance — no backend needed
  double walletBalance = 125.00;

  /// Maximum picks allowed per ticket
  static const int maxSelection = 5;

  // ── Getters ────────────────────────────────────────────────────────────────

  List<int> get selectedNumbers => List.unmodifiable(_selectedNumbers);
  List<int> get winningNumbers => List.unmodifiable(_winningNumbers);
  bool get canBuyTicket => _selectedNumbers.length == maxSelection;

  /// Win = all 5 selected numbers match all 5 winning numbers exactly
  bool get isWinner {
    if (_winningNumbers.isEmpty || _selectedNumbers.isEmpty) return false;
    return Set<int>.from(_selectedNumbers)
        .containsAll(_winningNumbers) &&
        Set<int>.from(_winningNumbers).containsAll(_selectedNumbers);
  }

  // ── Actions ────────────────────────────────────────────────────────────────

  /// Tap a number to select it; tap again to deselect
  void toggleNumber(int number) {
    if (_selectedNumbers.contains(number)) {
      _selectedNumbers.remove(number);
    } else if (_selectedNumbers.length < maxSelection) {
      _selectedNumbers.add(number);
    }
    notifyListeners();
  }

  bool isSelected(int number) => _selectedNumbers.contains(number);

  /// Generate 5 unique random winning numbers 1–50
  void generateWinningNumbers() {
    final random = Random();
    final Set<int> winners = {};
    while (winners.length < maxSelection) {
      winners.add(random.nextInt(50) + 1);
    }
    _winningNumbers = winners.toList()..sort();
    notifyListeners();
  }

  /// Clear everything to start fresh
  void resetGame() {
    _selectedNumbers.clear();
    _winningNumbers.clear();
    notifyListeners();
  }
}
