import 'package:flutter/material.dart';

import '../../models/boot.dart';
import '../../features/boot/boot_detail_screen.dart';

class BootCard extends StatefulWidget {
  final Boot boot;

  const BootCard({
    super.key,
    required this.boot,
  });

  @override
  State<BootCard> createState() => _BootCardState();
}

class _BootCardState extends State<BootCard> {
  bool hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hovering = true),
      onExit: (_) => setState(() => hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: Matrix4.identity()
  ..translateByDouble(
    0.0,
    hovering ? -6.0 : 0.0,
    0.0,
    1.0,
  ),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BootDetailScreen(
                  boot: widget.boot,
                ),
              ),
            );
          },
          child: Card(
            elevation: hovering ? 12 : 5,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    widget.boot.image.isNotEmpty
                        ? Image.asset(
                            widget.boot.image,
                            width: double.infinity,
                            height: 220,
                            fit: BoxFit.cover,
                          )
                        : Container(
                            width: double.infinity,
                            height: 220,
                            color: Colors.grey.shade300,
                            child: const Center(
                              child: Icon(
                                Icons.image_not_supported,
                                size: 70,
                              ),
                            ),
                          ),

                    Positioned(
                      top: 12,
                      right: 12,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.favorite_border,
                          color: Colors.red.shade400,
                        ),
                      ),
                    ),

                    Positioned(
                      left: 12,
                      top: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          widget.boot.bootRankScore.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.boot.brand,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        widget.boot.model,
                        style: const TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 20,
                          ),

                          const SizedBox(width: 6),

                          Text(
                            widget.boot.communityScore.toString(),
                          ),

                          const Spacer(),

                          Text(
                            "${widget.boot.weight} g",
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      Wrap(
                        spacing: 8,
                        children: [
                          Chip(
                            label: Text(widget.boot.tier),
                          ),
                          Chip(
                            label: Text(widget.boot.surface),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}