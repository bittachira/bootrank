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
    final leftWins = leftValue > rightValue;
    final rightWins = rightValue > leftValue;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              SizedBox(
                width: 40,
                child: Text(
                  "$leftValue",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: leftWins ? Colors.green : null,
                  ),
                ),
              ),

              Expanded(
                child: LinearProgressIndicator(
                  value: leftValue / 100,
                  minHeight: 10,
                  color: leftWins ? Colors.green : color,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              SizedBox(
                width: 40,
                child: Text(
                  "$rightValue",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: rightWins ? Colors.green : null,
                  ),
                ),
              ),

              Expanded(
                child: LinearProgressIndicator(
                  value: rightValue / 100,
                  minHeight: 10,
                  color: rightWins ? Colors.green : color,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}