import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String text;
  final Gradient? gradient;
  final Color? color;
  final String? backgroundImageUrl;

  const StatusBadge({
    super.key,
    required this.text,
    this.gradient,
    this.color,
    this.backgroundImageUrl,
  });

  bool get _isNetwork =>
      backgroundImageUrl != null &&
      (backgroundImageUrl!.startsWith('http://') ||
          backgroundImageUrl!.startsWith('https://'));

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        // Priority: background image > gradient > flat color, so
        // whichever ones the caller passes still work as expected.
        color: backgroundImageUrl == null && gradient == null
            ? (color ?? Colors.black45)
            : null,
        gradient: backgroundImageUrl == null ? gradient : null,
        borderRadius: BorderRadius.circular(20),
        image: backgroundImageUrl == null
            ? null
            : DecorationImage(
                image: _isNetwork
                    ? NetworkImage(backgroundImageUrl!)
                    : AssetImage(backgroundImageUrl!) as ImageProvider,
                fit: BoxFit.cover,
                // Darkens the image slightly so the white icon/text on
                // top stay readable regardless of the image's colours.
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.25),
                  BlendMode.darken,
                ),
              ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.bolt, size: 11, color: Colors.white),
          const SizedBox(width: 3),
          Text(
            text,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
