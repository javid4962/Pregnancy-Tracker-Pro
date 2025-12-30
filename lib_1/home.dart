import 'package:flutter/material.dart';
import 'baby_week_screen.dart';
import 'tips_screen.dart';
import 'supporting/developer_apps_page.dart';
import 'supporting/appbar_actions.dart';
import 'wallpapers.dart';

class HomeScreen extends StatefulWidget {
  static final GlobalKey<_HomeScreenState> globalKey =
      GlobalKey<_HomeScreenState>(); // Global key to control tab

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // ✅ Public getter for external access (used in AppBarActions)
  TabController get tabController => _tabController;

  final List<Tab> _tabs = const [
    Tab(icon: Icon(Icons.home), text: 'Home'),
    Tab(icon: Icon(Icons.lightbulb_outline), text: 'Tips'),
    Tab(icon: Icon(Icons.image), text: 'Wallpapers'),
    Tab(icon: Icon(Icons.apps), text: 'Our Apps'),
  ];

  final List<Widget> _tabScreens = const [
    BabyWeekScreen(),
    TipsScreen(),
    WallpapersScreen(),
    DeveloperAppsPage(),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: HomeScreen.globalKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 10,
        backgroundColor: const Color(0xFFEA4C89),
        centerTitle: true,
        title: const Text(
          'Pregnancy Tracker Pro',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        actions: const [
          AppBarActions(packageName: 'com.pixoplay.pregnancytrackerpro'),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: _tabs,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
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
