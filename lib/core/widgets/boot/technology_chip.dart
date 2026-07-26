import 'package:flutter/material.dart';

class TechnologyChip extends StatelessWidget {
  final String technology;

  const TechnologyChip({
    super.key,
    required this.technology,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(technology),
    );
  }
}