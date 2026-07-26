import 'package:flutter/material.dart';

import 'package:bootrank/data/boots/boot_repository.dart';
import 'package:bootrank/models/boot.dart';
import 'package:bootrank/core/widgets/boot_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Boots"),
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

          final results = boots.where((boot) {
            final text =
                "${boot.brand} ${boot.model}".toLowerCase();

            return text.contains(query.toLowerCase());
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search brand or model...",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      query = value;
                    });
                  },
                ),
              ),

              Expanded(
                child: results.isEmpty
                    ? const Center(
                        child: Text("No boots found"),
                      )
                    : ListView.builder(
                        itemCount: results.length,
                        itemBuilder: (context, index) {
                          return BootCard(
                            boot: results[index],
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}