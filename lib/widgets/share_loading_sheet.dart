import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ShareLoadingOverlay extends StatefulWidget {
  final VoidCallback onFinished;

  const ShareLoadingOverlay({super.key, required this.onFinished});

  @override
  State<ShareLoadingOverlay> createState() => _ShareLoadingOverlayState();
}

class _ShareLoadingOverlayState extends State<ShareLoadingOverlay> {
  static const _steps = [
    'Generating your sales link...',
    'Copying the caption to clipboard',
    'Saving the content to your profile',
    'Preparing the content for social media',
  ];

  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _runSequence();
  }

  Future<void> _runSequence() async {
    for (int i = 0; i < _steps.length; i++) {
      setState(() => _currentStep = i);
      await Future.delayed(const Duration(milliseconds: 900));
      if (!mounted) return;
    }
    await Future.delayed(const Duration(milliseconds: 300));
    if (mounted) widget.onFinished();
  }

  Widget build(BuildContext context) {
    return Material(
      // 👈 YE LINE ADD KARO
      type: MaterialType.transparency, // 👈 YE LINE ADD KARO
      child: Stack(
        // 👈 ORIGINAL "return Stack(" ko "child: Stack(" bana do
        children: [
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(color: Colors.black.withOpacity(0.35)),
            ),
          ),
          Center(
            child: Container(
              width: 220,
              padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 16,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: AppColors.primaryGreen, width: 1.5),
                    ),
                    child: Image.asset(
                      'assets/images/green_check.png',
                   
                    ),
                  ),
                  const SizedBox(height: 12),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: Text(
                      _steps[_currentStep],
                      key: ValueKey(_currentStep),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Quicksand',
                        fontSize: 12,
                        color: AppColors.textGrey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: TweenAnimationBuilder<double>(
                      duration: const Duration(milliseconds: 900),
                      tween: Tween(
                        begin: _currentStep / _steps.length,
                        end: (_currentStep + 1) / _steps.length,
                      ),
                      builder: (context, value, _) => LinearProgressIndicator(
                        value: value,
                        minHeight: 4,
                        backgroundColor: AppColors.divider,
                        valueColor: const AlwaysStoppedAnimation(
                            AppColors.primaryGreen),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ), 
    );
  }
}

class RedirectingScreen extends StatefulWidget {
  final String platform;

  const RedirectingScreen({super.key, required this.platform});

  @override
  State<RedirectingScreen> createState() => _RedirectingScreenState();
}

class _RedirectingScreenState extends State<RedirectingScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 1400), () {
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFEDA75),
                    Color(0xFFFA7E1E),
                    Color(0xFFD62976),
                    Color(0xFF962FBF),
                    Color(0xFF4F5BD5),
                  ],
                ),
              ),
              child: const Icon(Icons.camera_alt_outlined,
                  color: Colors.white, size: 30),
            ),
            const SizedBox(height: 10),
            const Text(
              'from',
              style: TextStyle(
                  fontFamily: 'Quicksand',
                  fontSize: 10,
                  color: AppColors.textGrey),
            ),
            const Text(
              'Meta',
              style: TextStyle(
                fontFamily: 'Quicksand',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.textGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
