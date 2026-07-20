import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    const icons = [
      Icons.explore_outlined,
      Icons.search,
      Icons.home_filled,
      Icons.chat_bubble_outline,
      Icons.person_outline,
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: icons
              .map((icon) => Icon(icon, color: Colors.white, size: 24))
              .toList(),
        ),
      ),
    );
  }
}
