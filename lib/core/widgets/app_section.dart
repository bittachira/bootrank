import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import 'section_title.dart';

class AppSection extends StatelessWidget {
  final String title;
  final Widget child;

  const AppSection({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(title: title),
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ),
    );
  }
}