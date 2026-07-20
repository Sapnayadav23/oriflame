import 'package:flutter/material.dart';
import 'package:oriflame/widgets/app_launcher.dart';
import '../models/post_model.dart';
import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/post_card.dart';
import '../widgets/share_loading_sheet.dart';
import '../widgets/top_tab_bar.dart';
import 'building_posts_screen.dart';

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
    
    await Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.transparent,
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 250),
        pageBuilder: (_, __, ___) => ShareLoadingOverlay(onFinished: () {
          AppLauncher.openApp(platform); // 👈 ye add karo
        }),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          );
        },
      ),
    );
    if (!mounted) return;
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
                          onFinished: () => setState(() => _isBuilding = false),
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
