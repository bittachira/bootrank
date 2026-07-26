import 'package:flutter/material.dart';

import 'package:bootrank/screens/search_screen.dart';
import 'package:bootrank/screens/ranking_screen.dart';
import 'package:bootrank/screens/profile_screen.dart';

import 'package:bootrank/core/widgets/search_bar_widget.dart';
import 'package:bootrank/core/widgets/find_boot_button.dart';
import 'package:bootrank/core/widgets/app_section.dart';

import 'widgets/trending_boots.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeContent(),
    SearchScreen(),
    RankingScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("⚽ BootRank"),
        centerTitle: true,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: "Ranking",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        SearchBarWidget(),

        SizedBox(height: 20),

        FindBootButton(),

        AppSection(
          title: "Trending",
          child: TrendingBoots(),
        ),
      ],
    );
  }
}