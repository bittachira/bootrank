import 'package:flutter/material.dart';

import '../../models/boot.dart';

import '../../core/widgets/app_card.dart';
import '../../core/widgets/boot/info_chip.dart';
import '../../core/widgets/boot/performance_bar.dart';
import '../../core/widgets/boot/score_card.dart';
import '../../core/widgets/boot/section_header.dart';
import '../../core/widgets/boot/technology_chip.dart';

class BootDetailScreen extends StatelessWidget {
  final Boot boot;

  const BootDetailScreen({
    super.key,
    required this.boot,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(boot.model),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.asset(
              boot.image,
              height: 320,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 20),

          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  boot.brand,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  boot.model,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: ScoreCard(
                        title: "BootRank",
                        score: boot.bootRankScore,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ScoreCard(
                        title: "Community",
                        score: boot.communityScore,
                        color: Colors.amber,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    InfoChip(
                      icon: Icons.workspace_premium,
                      label: boot.tier,
                    ),
                    InfoChip(
                      icon: Icons.grass,
                      label: boot.surface,
                    ),
                    InfoChip(
                      icon: Icons.fitness_center,
                      label: "${boot.weight} g",
                    ),
                  ],
                ),

                const SectionHeader(
                  title: "Description",
                ),

                Text(
                  boot.description,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),

                const SectionHeader(
                  title: "Technologies",
                ),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: boot.technologies
                      .map(
                        (tech) => TechnologyChip(
                          technology: tech,
                        ),
                      )
                      .toList(),
                ),

                const SectionHeader(
                  title: "Performance",
                ),

                PerformanceBar(
                  title: "Speed",
                  value: boot.speed,
                  color: Colors.red,
                  icon: Icons.bolt,
                ),

                PerformanceBar(
                  title: "Touch",
                  value: boot.touch,
                  color: Colors.blue,
                  icon: Icons.sports_soccer,
                ),

                PerformanceBar(
                  title: "Comfort",
                  value: boot.comfort,
                  color: Colors.green,
                  icon: Icons.airline_seat_recline_normal,
                ),

                PerformanceBar(
                  title: "Traction",
                  value: boot.traction,
                  color: Colors.orange,
                  icon: Icons.grass,
                ),

                PerformanceBar(
                  title: "Stability",
                  value: boot.stability,
                  color: Colors.purple,
                  icon: Icons.shield,
                ),

                PerformanceBar(
                  title: "Durability",
                  value: boot.durability,
                  color: Colors.brown,
                  icon: Icons.build,
                ),

                PerformanceBar(
                  title: "Weight Score",
                  value: boot.weightScore,
                  color: Colors.teal,
                  icon: Icons.fitness_center,
                ),

                const SectionHeader(
                  title: "Pros",
                ),

                ...boot.pros.map(
                  (pro) => ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                    title: Text(pro),
                  ),
                ),

                const SectionHeader(
                  title: "Cons",
                ),

                ...boot.cons.map(
                  (con) => ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.cancel,
                      color: Colors.red,
                    ),
                    title: Text(con),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}