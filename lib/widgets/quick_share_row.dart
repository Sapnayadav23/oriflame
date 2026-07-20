import 'package:flutter/material.dart';

class QuickShareRow extends StatelessWidget {
  final void Function(String platform) onShareTap;

  const QuickShareRow({super.key, required this.onShareTap});

  @override
  Widget build(BuildContext context) {
    final icons = <_ShareIcon>[
      _ShareIcon('instagram_post', 'assets/images/icons/instagram_solid.png'),
      _ShareIcon(
          'instagram_story', 'assets/images/icons/instagram_outline.png'),
      _ShareIcon('facebook_post', 'assets/images/icons/facebook_solid.png'),
      _ShareIcon('facebook_page', 'assets/images/icons/facebook_outline.png'),
      _ShareIcon('messenger', 'assets/images/icons/messenger.png'),
      _ShareIcon('tiktok', 'assets/images/icons/tiktok.png'),
    ];

    return Row(
      children: [
        const Text(
          'Quick share to:',
          style: TextStyle(
              fontFamily: 'Quicksand', fontSize: 11, color: Colors.white),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: icons.map((icon) {
              return GestureDetector(
                onTap: () => onShareTap(icon.platform),
                child: Image.asset(
                  icon.assetPath,
                  width: 26,
                  height: 26,
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _ShareIcon {
  final String platform;
  final String assetPath;

  const _ShareIcon(this.platform, this.assetPath);
}
