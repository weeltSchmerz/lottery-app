import 'dart:math';
import 'package:flutter/foundation.dart';

class GameProvider extends ChangeNotifier {
  final List<int> _selectedNumbers = [];
  List<int> _winningNumbers = [];

  double walletBalance = 125.00;

  static const int maxSelection = 5;
  static const double ticketPrice = 10.0;

  bool _winningsApplied = false;

  // ── Getters ─────────────────────────────────────────────

  List<int> get selectedNumbers => List.unmodifiable(_selectedNumbers);
  List<int> get winningNumbers => List.unmodifiable(_winningNumbers);

  bool get canBuyTicket =>
      _selectedNumbers.length == maxSelection &&
      walletBalance >= ticketPrice;

  // ── Match logic ─────────────────────────────────────────

  int get matchCount {
    return _selectedNumbers
        .where((n) => _winningNumbers.contains(n))
        .length;
  }

  // ── Prize system ────────────────────────────────────────

  double get prizeAmount {
    switch (matchCount) {
      case 5:
        return 1000;
      case 4:
        return 200;
      case 3:
        return 50;
      default:
        return 0;
    }
  }

  bool get isWinner => prizeAmount > 0;

  // ── Actions ─────────────────────────────────────────────

  void toggleNumber(int number) {
    if (_selectedNumbers.contains(number)) {
      _selectedNumbers.remove(number);
    } else if (_selectedNumbers.length < maxSelection) {
      _selectedNumbers.add(number);
    }
    notifyListeners();
  }

  bool isSelected(int number) => _selectedNumbers.contains(number);

  void generateWinningNumbers() {
    if (walletBalance < ticketPrice) return;

    walletBalance -= ticketPrice;

    final random = Random();
    final Set<int> winners = {};

    while (winners.length < maxSelection) {
      winners.add(random.nextInt(50) + 1);
    }

    _winningNumbers = winners.toList()..sort();
    _winningsApplied = false; // reset for new round

    notifyListeners();
  }

  void applyWinnings() {
    if (_winningsApplied) return;

    walletBalance += prizeAmount;
    _winningsApplied = true;

    notifyListeners();
  }

  void resetGame() {
    _selectedNumbers.clear();
    _winningNumbers.clear();
    _winningsApplied = false;
    notifyListeners();
  }
}
