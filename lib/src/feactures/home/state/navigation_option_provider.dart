import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

class NavigationItem {
  final int index;
  final IconData icon;
  final String tag;
  const NavigationItem({
    required this.index,
    required this.icon,
    required this.tag,
  });
}

List<NavigationItem> navigationItems = const [
  NavigationItem(index: 0, icon: Icons.home_filled, tag: 'Explorar'),
  NavigationItem(index: 0, icon: Icons.favorite_border, tag: 'Favorito'),
  NavigationItem(index: 1, icon: Icons.shopping_bag_outlined, tag: 'Bolsa'),
];

final navigationItem = StateProvider<NavigationItem>(
  (ref) => navigationItems[0],
);
