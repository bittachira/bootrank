import 'package:flutter/material.dart';

import '../../../data/boots/boot_repository.dart';
import '../../../models/boot.dart';

import '../../../core/widgets/horizontal_boot_list.dart';

class TrendingBoots extends StatelessWidget {
  const TrendingBoots({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Boot>>(
      future: BootRepository.loadBoots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(30),
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              "Error loading boots:\n${snapshot.error}",
            ),
          );
        }

        final boots = snapshot.data ?? [];

        return HorizontalBootList(
          boots: boots,
        );
      },
    );
  }
}