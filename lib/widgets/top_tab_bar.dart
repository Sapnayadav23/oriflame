import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TopTabBar extends StatelessWidget {
  const TopTabBar({super.key});

  static const _tabs = ['Smart Post', 'Library', 'Communities', 'Share&Win'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.divider)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: _tabs.map((label) {
          final bool active = label == 'Smart Post';
          return Text(
            label,
            style: active ? AppTextStyles.tabActive : AppTextStyles.tabInactive,
          );
        }).toList(),
      ),
    );
  }
}
