import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'safe_network_image.dart';

/// Top bar: "Your Assistant" avatar on the left, brand wordmark centered,
/// camera icon on the right. Matches the header repeated on every screen
/// in the Figma file.
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Row(
          children: [
            const Expanded(
              child: Center(
                child: SizedBox(
                  height: 28,
                  child: SafeNetworkImage(
                    url: 'assets/images/oriflame_logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryGreen,
              ),
              child: const Icon(Icons.camera_alt_outlined,
                  color: Colors.white, size: 18),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(64);
}

class _AssistantIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            const SafeCircleAvatar(
              // Was a `https://i.pravatar.cc/...` network URL — same issue
              // as the post author avatar: no internet in the preview
              // meant this always fell back to the broken-image icon.
              url: 'assets/images/avatar.png',
              radius: 16,
            ),
            Positioned(
              right: -2,
              bottom: -2,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  color: AppColors.primaryGreen,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.auto_awesome,
                    size: 8, color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        const Text('Your Assistant',
            style: TextStyle(
                fontFamily: 'Quicksand',
                fontSize: 9,
                color: AppColors.textGrey)),
      ],
    );
  }
}
