import 'package:flutter/material.dart';
import '../../models/boot.dart';
import 'boot_card.dart';
import '../../features/boot/boot_detail_screen.dart';

class HorizontalBootList extends StatelessWidget {
  final List<Boot> boots;

  const HorizontalBootList({
    super.key,
    required this.boots,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 430,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: boots.length,
        separatorBuilder: (_, _) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 320,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BootDetailScreen(
                      boot: boots[index],
                    ),
                  ),
                );
              },
              child: BootCard(
                boot: boots[index],
              ),
            ),
          );
        },
      ),
    );
  }
}