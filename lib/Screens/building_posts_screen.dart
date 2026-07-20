import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SmartPostsBuildingChecklist extends StatefulWidget {
  final VoidCallback onFinished;

  const SmartPostsBuildingChecklist({super.key, required this.onFinished});

  @override
  State<SmartPostsBuildingChecklist> createState() =>
      _SmartPostsBuildingChecklistState();
}

class _SmartPostsBuildingChecklistState
    extends State<SmartPostsBuildingChecklist> {
  static const _steps = [
    'Preparing popular content for you',
    'Crafting a caption to boost engagement',
    'Adding your personal referral link and code',
    'Finding trending songs on other social media',
  ];

  int _activeStep = 0;
  int _completedCount = 0;
  bool _allSet = false;

  @override
  void initState() {
    super.initState();
    _runSequence();
  }

  Future<void> _runSequence() async {
    for (int i = 0; i < _steps.length; i++) {
      if (!mounted) return;
      setState(() => _activeStep = i);

      await Future.delayed(const Duration(milliseconds: 900));
      if (!mounted) return;

      setState(() => _completedCount = i + 1);
    }

    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    setState(() => _allSet = true);

    await Future.delayed(const Duration(milliseconds: 900));
    if (mounted) widget.onFinished();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Building personalised\nSmart Posts for you!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 28),
              // Wrapping the checklist block in IntrinsicWidth makes it
              // size to its own natural content width, instead of the
              // Expanded row inside stretching full-screen-width — so the
              // whole icon+text block now centers as a group, not just
              // the heading above it.
              IntrinsicWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(_steps.length, (i) {
                    final bool done = i < _completedCount;
                    final bool active = i == _activeStep && !done;
                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      child: _StepRow(
                        key: ValueKey('$i-$done-$active'),
                        text: _steps[i],
                        done: done,
                        active: active,
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 20),
              AnimatedOpacity(
                opacity: _allSet ? 1 : 0,
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOut,
                child: const Text(
                  'All set! Get ready to share...',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  final String text;
  final bool done;
  final bool active;

  const _StepRow({
    super.key,
    required this.text,
    required this.done,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 22,
            height: 22,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, anim) =>
                  ScaleTransition(scale: anim, child: child),
              child: done
                  ? const Icon(
                      Icons.check_circle,
                      key: ValueKey('done'),
                      color: AppColors.primaryGreen,
                      size: 22,
                    )
                  : active
                      ? const SizedBox(
                          key: ValueKey('active'),
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primaryGreen,
                          ),
                        )
                      : Icon(
                          Icons.circle_outlined,
                          key: const ValueKey('pending'),
                          color: AppColors.divider,
                          size: 20,
                        ),
            ),
          ),
          const SizedBox(width: 14),
          Flexible(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: TextStyle(
                fontSize: 13.5,
                height: 1.3,
                fontWeight:
                    (done || active) ? FontWeight.w600 : FontWeight.w400,
                color:
                    (done || active) ? AppColors.textDark : AppColors.textGrey,
              ),
              child: Text(text),
            ),
          ),
        ],
      ),
    );
  }
}
