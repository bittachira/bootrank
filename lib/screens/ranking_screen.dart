import 'package:flutter/material.dart';

import 'package:bootrank/core/widgets/boot_card.dart';
import 'package:bootrank/data/boots/boot_repository.dart';
import 'package:bootrank/models/boot.dart';

class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Top Rated Boots"),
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

          boots.sort(
            (a, b) => b.bootRankScore.compareTo(a.bootRankScore),
          );

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: boots.length,
            itemBuilder: (context, index) {
              final boot = boots[index];

              return Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.green,
                        child: Text(
                          "${index + 1}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          "${boot.brand} ${boot.model}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),

                      Text(
                        boot.bootRankScore.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  BootCard(
                    boot: boot,
                  ),

                  const SizedBox(height: 20),
                ],
              );
            },
          );
        },
      ),
    );
  }
}