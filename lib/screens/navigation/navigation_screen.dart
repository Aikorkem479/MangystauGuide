import 'package:flutter/material.dart';
import '../../widgets/navigation_option_card.dart';
import '../../data/mangystau_destinations.dart';
import '../../theme/app_theme.dart';
import '../map/map_screen.dart';
import 'route_planning_screen.dart';
import 'ar_navigation_screen.dart';

class NavigationScreen extends StatelessWidget {
  const NavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final destinations = MangystauDestinations.getDestinations();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Маршрут және навигация'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          NavigationOptionCard(
            title: 'Маршрут құрастыру',
            description: 'Жеке маршрут құрастыру',
            icon: Icons.route_rounded,
            color: AppTheme.primaryColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RoutePlanningScreen(
                    destinations: destinations,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          NavigationOptionCard(
            title: 'Карта және GPS',
            description: 'Карта және GPS навигация',
            icon: Icons.map_rounded,
            color: AppTheme.secondaryColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MapScreen(
                    destinations: destinations,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          NavigationOptionCard(
            title: 'AR Навигация',
            description: 'Камера арқылы достопримечательностерді көру',
            icon: Icons.camera_alt_rounded,
            color: AppTheme.primaryDark,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ARNavigationScreen(
                    destinations: destinations,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          NavigationOptionCard(
            title: 'Көлік және бағыттау',
            description: 'Көлік және бағыттау жүйесі',
            icon: Icons.directions_transit,
            color: Colors.orange,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MapScreen(
                    destinations: destinations,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

