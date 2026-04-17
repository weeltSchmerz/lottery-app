// widgets/number_ball.dart
// Reusable circular number display — used on Home and Results screens
//
// Variants:
//   isGold  = true  → orange/gold filled ball (selected numbers)
//   isGold  = false → blue filled ball (winning numbers)
//   isOutline= true  → white with grey border (unmatched user numbers)

import 'package:flutter/material.dart';

class NumberBall extends StatelessWidget {
  final int number;

  /// Gold/orange fill (selected or matched user numbers)
  final bool isGold;

  /// Grey-outline style (unmatched user numbers on Result screen)
  final bool isOutline;

  /// Diameter of the ball in logical pixels
  final double size;

  const NumberBall({
    super.key,
    required this.number,
    this.isGold = false,
    this.isOutline = false,
    this.size = 46,
  });

  @override
  Widget build(BuildContext context) {
    // Determine colours based on variant
    final Color bgColor = isOutline
        ? Colors.white
        : isGold
            ? const Color(0xFFFFC107) // Gold / amber
            : const Color(0xFF1565C0); // Blue

    final Color textColor = isOutline ? Colors.black54 : Colors.white;

    final BoxBorder? border = isOutline
        ? Border.all(color: const Color(0xFFBBBBBB), width: 1.5)
        : null;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bgColor,
        border: border,
        boxShadow: isOutline
            ? null
            : [
                BoxShadow(
                  color: bgColor.withOpacity(0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
      ),
      child: Center(
        child: Text(
          // Zero-pad to 2 digits to match the reference design (07, 14, etc.)
          number.toString().padLeft(2, '0'),
          style: TextStyle(
            color: textColor,
            fontSize: size * 0.30,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
