import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/post_card.dart';
import '../widgets/share_loading_sheet.dart';
import '../widgets/top_tab_bar.dart';
import 'building_posts_screen.dart';

/// The single screen required by the assignment: a vertically-scrollable,
/// reel-like feed of "Smart Post" cards (Content 10 / 11 / 21 in the
/// Figma file), each with a delayed product box, editable caption and
/// quick-share row.
class SmartPostScreen extends StatefulWidget {
  const SmartPostScreen({super.key});

  @override
  State<SmartPostScreen> createState() => _SmartPostScreenState();
}

class _SmartPostScreenState extends State<SmartPostScreen> {
  final PageController _pageController = PageController();
  int _activeIndex = 0;

  // True while the "Building personalised Smart Posts for you!" checklist
  // is running. It's shown INLINE, in the exact spot the post feed will
  // occupy — not as a separate screen — so the header/tab bar never move.
  bool _isBuilding = true;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _handleShare(String platform) async {
    // Step 1: push the blurred-backdrop loading overlay ON TOP of the
    // current post (transparent route so the post behind stays visible
    // and gets blurred, matching Figma's "Content 4"). Fades in/out
    // smoothly instead of popping in instantly.
    await Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.transparent,
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 250),
        pageBuilder: (_, __, ___) => ShareLoadingOverlay(
          onFinished: () => Navigator.of(context).pop(),
        ),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          );
        },
      ),
    );
    if (!mounted) return;
    // Step 2: navigate to the "opening <platform>" redirect placeholder
    // ("Content 5") with a matching fade instead of the default slide.
    await Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, __, ___) => RedirectingScreen(platform: platform),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(),
      body: Column(
        children: [
          const TopTabBar(),
          Expanded(
            child: Stack(
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 550),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  transitionBuilder: (child, animation) {
                    // Fade + gentle upward slide + scale, so the feed feels
                    // like it "settles in" rather than snapping into place.
                    final slide = Tween<Offset>(
                      begin: const Offset(0, 0.04),
                      end: Offset.zero,
                    ).animate(animation);
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: slide,
                        child: ScaleTransition(
                          scale: Tween<double>(begin: 0.98, end: 1.0)
                              .animate(animation),
                          child: child,
                        ),
                      ),
                    );
                  },
                  layoutBuilder: (currentChild, previousChildren) => Stack(
                    fit: StackFit.expand,
                    children: [
                      ...previousChildren,
                      if (currentChild != null) currentChild,
                    ],
                  ),
                  child: _isBuilding
                      ? SmartPostsBuildingChecklist(
                          key: const ValueKey('checklist'),
                          onFinished: () =>
                              setState(() => _isBuilding = false),
                        )
                      : PageView.builder(
                          key: const ValueKey('feed'),
                          controller: _pageController,
                          scrollDirection: Axis.vertical,
                          itemCount: demoPosts.length,
                          onPageChanged: (i) =>
                              setState(() => _activeIndex = i),
                          itemBuilder: (context, index) {
                            return PostCard(
                              post: demoPosts[index],
                              isActive: index == _activeIndex,
                              index: index,
                              total: demoPosts.length,
                              onShare: _handleShare,
                            );
                          },
                        ),
                ),
                // Floats transparently over the image, not a separate
                // white bar — matches the Figma reference.
                if (!_isBuilding)
                  const Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: BottomNav(),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
