import 'dart:developer';
import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/dash%20board/pages/src_home_page.dart';
import 'package:librrr_management/core/const_value.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';
import 'package:shared_preferences/shared_preferences.dart';

class IntroScreen extends StatelessWidget {
  final String? skipButton;
  final IconData icon;
  final String headText;
  final String text;
  final int highlightedDotIndex;
  final VoidCallback onNext;
  final String buttonText;

  const IntroScreen({
    super.key,
    this.skipButton,
    required this.icon,
    required this.headText,
    required this.text,
    required this.highlightedDotIndex,
    required this.onNext,
    required this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isWeb = constraints.maxWidth > 600;
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            resistingIntro(context);
                            clearNavigateToHome(
                                const DashboardScreen(), context);
                          },
                          child: Text(
                            skipButton ?? 'Skip',
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(color: c.onSurfaceVariant),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: isWeb ? 196 : 176,
                        width: isWeb ? 196 : 176,
                        decoration: BoxDecoration(
                          color: c.primaryContainer,
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: c.outlineVariant,
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            icon,
                            size: isWeb ? 84 : 72,
                            color: c.onPrimaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(height: 36),
                      Text(
                        headText,
                        style: Theme.of(context).textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        text,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: c.onSurfaceVariant,
                              height: 1.5,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(4, (index) {
                          final bool isActive = index == highlightedDotIndex;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 240),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 8,
                            width: isActive ? 28 : 8,
                            decoration: BoxDecoration(
                              color: isActive ? c.primary : c.outlineVariant,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: onNext,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: c.primary,
                            foregroundColor: c.onPrimary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: Text(
                            buttonText,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(color: c.onPrimary),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// function to turn off intro page not showing again
Future<void> resistingIntro(BuildContext context) async {
  final shared = await SharedPreferences.getInstance();
  await shared.setBool(isSelected, true);
  log('skip button is pressed from intro page');
}
