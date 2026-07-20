import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SafeNetworkImage extends StatelessWidget {
  final String url;
  final BoxFit fit;

  const SafeNetworkImage(
      {super.key, required this.url, this.fit = BoxFit.cover});

  bool get _isNetwork =>
      url.startsWith('http://') || url.startsWith('https://');

  Widget _errorPlaceholder() {
    return Container(
      color: const Color(0xFFDADADA),
      child: const Center(
        child: Icon(Icons.image_not_supported_outlined,
            color: Colors.white70, size: 32),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_isNetwork) {
      return Image.asset(
        url,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _errorPlaceholder(),
      );
    }
    return Image.network(
      url,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          color: AppColors.divider,
          child: const Center(
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => _errorPlaceholder(),
    );
  }
}

/// A circular avatar that falls back to a plain colored circle with an
/// icon when the network image can't load, instead of throwing.
class SafeCircleAvatar extends StatelessWidget {
  final String url;
  final double radius;
  final Color borderColor;

  const SafeCircleAvatar(
      {super.key,
      required this.url,
      this.radius = 16,
      this.borderColor = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(1.5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: 1.5),
      ),
      child: ClipOval(
        child: SizedBox(
          width: radius * 2,
          height: radius * 2,
          child: SafeNetworkImage(url: url, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
