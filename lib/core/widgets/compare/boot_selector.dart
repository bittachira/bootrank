import 'package:flutter/material.dart';
import 'package:bootrank/models/boot.dart';

class BootSelector extends StatelessWidget {
  final String title;
  final Boot? selectedBoot;
  final List<Boot> boots;
  final ValueChanged<Boot?> onChanged;

  const BootSelector({
    super.key,
    required this.title,
    required this.selectedBoot,
    required this.boots,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),

        const SizedBox(height: 8),

        DropdownButtonFormField<Boot>(
          initialValue: selectedBoot,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
          items: boots.map((boot) {
            return DropdownMenuItem(
              value: boot,
              child: Text("${boot.brand} ${boot.model}"),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}