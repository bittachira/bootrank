import 'package:flutter/material.dart';

import 'package:bootrank/core/widgets/compare/boot_selector.dart';
import 'package:bootrank/core/widgets/compare/comparison_row.dart';
import 'package:bootrank/data/boots/boot_repository.dart';
import 'package:bootrank/models/boot.dart';

class CompareScreen extends StatefulWidget {
  const CompareScreen({super.key});

  @override
  State<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends State<CompareScreen> {
  Boot? leftBoot;
  Boot? rightBoot;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Compare Boots"),
      ),
      body: FutureBuilder<List<Boot>>(
        future: BootRepository.loadBoots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          final boots = snapshot.data ?? [];

          if (boots.isEmpty) {
            return const Center(
              child: Text("No boots available"),
            );
          }

          leftBoot ??= boots.first;

          if (boots.length > 1) {
            rightBoot ??= boots[1];
          } else {
            rightBoot ??= boots.first;
          }

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              BootSelector(
                title: "First Boot",
                selectedBoot: leftBoot,
                boots: boots,
                onChanged: (boot) {
                  setState(() {
                    leftBoot = boot;
                  });
                },
              ),

              const SizedBox(height: 20),

              BootSelector(
                title: "Second Boot",
                selectedBoot: rightBoot,
                boots: boots,
                onChanged: (boot) {
                  setState(() {
                    rightBoot = boot;
                  });
                },
              ),

              const SizedBox(height: 30),

              const Divider(),

              ComparisonRow(
                title: "Speed",
                icon: Icons.bolt,
                color: Colors.red,
                leftValue: leftBoot!.speed,
                rightValue: rightBoot!.speed,
              ),

              ComparisonRow(
                title: "Touch",
                icon: Icons.sports_soccer,
                color: Colors.blue,
                leftValue: leftBoot!.touch,
                rightValue: rightBoot!.touch,
              ),

              ComparisonRow(
                title: "Comfort",
                icon: Icons.airline_seat_recline_normal,
                color: Colors.green,
                leftValue: leftBoot!.comfort,
                rightValue: rightBoot!.comfort,
              ),

              ComparisonRow(
                title: "Traction",
                icon: Icons.grass,
                color: Colors.orange,
                leftValue: leftBoot!.traction,
                rightValue: rightBoot!.traction,
              ),

              ComparisonRow(
                title: "Stability",
                icon: Icons.shield,
                color: Colors.purple,
                leftValue: leftBoot!.stability,
                rightValue: rightBoot!.stability,
              ),

              ComparisonRow(
                title: "Durability",
                icon: Icons.build,
                color: Colors.brown,
                leftValue: leftBoot!.durability,
                rightValue: rightBoot!.durability,
              ),

              ComparisonRow(
                title: "Weight Score",
                icon: Icons.fitness_center,
                color: Colors.teal,
                leftValue: leftBoot!.weightScore,
                rightValue: rightBoot!.weightScore,
              ),
            ],
          );
        },
      ),
    );
  }
}