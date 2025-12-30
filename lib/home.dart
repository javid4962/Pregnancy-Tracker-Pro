// lib/home.dart
import 'package:flutter/material.dart';
import 'package:pregnancy_tracker_pro/supporting/language_selector.dart';

import 'baby_week_screen.dart';
import 'tips_screen.dart';

import 'supporting/appbar_actions.dart';
import 'wallpapers.dart';

class HomeScreen extends StatefulWidget {
  static final GlobalKey<_HomeScreenState> globalKey =
      GlobalKey<_HomeScreenState>();

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  TabController get tabController => _tabController;

  final List<Tab> _tabs = const [
    Tab(icon: Icon(Icons.home), text: 'Home'),
    Tab(icon: Icon(Icons.lightbulb_outline), text: 'Tips'),
    Tab(icon: Icon(Icons.image), text: 'Wallpapers'),
  ];

  final List<Widget> _tabScreens = const [
    BabyWeekScreen(),
    TipsScreen(),
    WallpapersScreen(),
  ];

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: _tabs.length, vsync: this);

    /// Prime the first interstitial once on start-up
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /* ───────────────────────── UI ───────────────────────── */
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // draw under status-bar
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFEA4C89),
        centerTitle: true,
        titleSpacing: 0,
        // Remove: toolbarHeight & manual padding
        title: const SafeArea(
          bottom: false, // don't push down bottom widgets
          child: Text(
            'Pregnancy Tracker Pro',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        actions: const [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.only(right: 12),
              child: LanguageSelector(),
            ),
          ),
          SafeArea(
            bottom: false,
            child: AppBarActions(
              packageName: 'com.pixoplay.pregnancytrackerpro',
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: TabBar(
            controller: _tabController,
            tabs: _tabs,
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold),
            onTap: (index) {
              if (index == _tabController.previousIndex) return;
            },
          ),
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        physics: const BouncingScrollPhysics(),
        children: _tabScreens,
      ),
    );
  }
}
