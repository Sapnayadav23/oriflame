import 'package:flutter/material.dart';
import 'brand_icons.dart';

class QuickShareRow extends StatelessWidget {
  final void Function(String platform) onShareTap;

  const QuickShareRow({super.key, required this.onShareTap});

  static const _igGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFEDA75), Color(0xFFD62976), Color(0xFF962FBF)],
  );

  @override
  Widget build(BuildContext context) {
    final icons = <_ShareIcon>[
      _ShareIcon('instagram_post', const InstagramMark(size: 13),
          gradient: _igGradient),
      _ShareIcon('instagram_story', const InstagramMark(size: 13),
          gradient: _igGradient),
      _ShareIcon('facebook_post', const FacebookMark(size: 14),
          color: const Color(0xFF1877F2)),
      _ShareIcon('facebook_page', const FacebookMark(size: 14),
          color: const Color(0xFF3B5998)),
      _ShareIcon('messenger', const MessengerMark(size: 14),
          color: const Color(0xFF00B2FF)),
      _ShareIcon('tiktok', const TikTokMark(size: 15), color: Colors.black),
    ];

    return Row(
      children: [
        const Text('Quick share to:',
            style: TextStyle(
        fontFamily: 'Quicksand',fontSize: 11, color: Colors.white)),
        const SizedBox(width: 8),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: icons.map((icon) {
              return GestureDetector(
                onTap: () => onShareTap(icon.platform),
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: icon.gradient == null ? icon.color : null,
                    gradient: icon.gradient,
                  ),
                  alignment: Alignment.center,
                  child: icon.child,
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
  final Widget child;
  final Color? color;
  final Gradient? gradient;

  const _ShareIcon(this.platform, this.child, {this.color, this.gradient});
}
