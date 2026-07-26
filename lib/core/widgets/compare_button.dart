import 'package:flutter/material.dart';
import 'package:bootrank/features/compare/compare_screen.dart';

class CompareButton extends StatelessWidget {
  const CompareButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.compare_arrows),
        label: const Text(
          "Compare Two Boots",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CompareScreen(),
            ),
          );
        },
      ),
    );
  }
}