import 'package:flutter/material.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:movie_demo_app/l10n/app_locale.dart';

class BottomNavigationBar extends StatelessWidget {
  const BottomNavigationBar({super.key, required this.navigation});
  final StatefulNavigationShell navigation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigation,
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (index) => navigation.goBranch(
          index,
          initialLocation: index == navigation.currentIndex,
        ),
        selectedIndex: navigation.currentIndex,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: AppLocale.home.getString(context),
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite),
            label: AppLocale.explore.getString(context),
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: AppLocale.profile.getString(context),
          ),
        ],
      ),
    );
  }
}
