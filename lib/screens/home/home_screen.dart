import 'package:cat_tinder/state/cat_controller.dart';
import 'package:cat_tinder/theme/app_assets.dart';
import 'package:flutter/material.dart';

import 'widgets/home_app_bar.dart';
import 'widgets/home_body.dart';
import 'widgets/home_bottom_bar.dart';

import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<CatController>().loadInitial();
    });
  }

  void _onDestinationSelected(int value) {
    if (value == _index) return;
    setState(() => _index = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const HomeAppBar(),
      drawer: Drawer(
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  AppAssets.catBreed,
                  width: 80,
                  height: 80,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 16),
                const Text('Menu coming soon'),
              ],
            ),
          ),
        ),
      ),
      body: HomeBody(index: _index),
      bottomNavigationBar: HomeBottomNavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _onDestinationSelected,
      ),
    );
  }
}
