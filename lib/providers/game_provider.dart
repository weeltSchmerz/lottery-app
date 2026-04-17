import 'dart:math';
import 'package:flutter/foundation.dart';

class GameProvider extends ChangeNotifier {
  final List<int> _selectedNumbers = [];
  List<int> _winningNumbers = [];

  double walletBalance = 125.00;

  static const int maxSelection = 5;

  List<int> get selectedNumbers => List.unmodifiable(_selectedNumbers);
  List<int> get winningNumbers => List.unmodifiable(_winningNumbers);

  bool get canBuyTicket => _selectedNumbers.length == maxSelection;

  // ✅ NEW: match count
  int get matchCount {
    return _selectedNumbers
        .where((n) => _winningNumbers.contains(n))
        .length;
  }

  // ✅ UPDATED win logic
  bool get isWinner => matchCount >= 3;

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
    final random = Random();
    final Set<int> winners = {};

    while (winners.length < maxSelection) {
      winners.add(random.nextInt(50) + 1);
    }

    _winningNumbers = winners.toList()..sort();
    notifyListeners();
  }

  void resetGame() {
    _selectedNumbers.clear();
    _winningNumbers.clear();
    notifyListeners();
  }
}
