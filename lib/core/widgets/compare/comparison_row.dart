import 'package:flutter/material.dart';

class ComparisonRow extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final int leftValue;
  final int rightValue;

  const ComparisonRow({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.leftValue,
    required this.rightValue,
  });

  @override
  Widget build(BuildContext context) {
    final bool leftWins = leftValue > rightValue;
    final bool rightWins = rightValue > leftValue;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Expanded(
              child: Text(
                leftValue.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: leftWins ? Colors.green : null,
                ),
              ),
            ),

            Icon(icon, color: color),

            const SizedBox(width: 10),

            Expanded(
              flex: 2,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(width: 10),

            Icon(icon, color: color),

            Expanded(
              child: Text(
                rightValue.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: rightWins ? Colors.green : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}