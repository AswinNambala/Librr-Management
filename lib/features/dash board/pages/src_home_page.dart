import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/dash%20board/pages/mobile%20screen/mobile_src_dash_board.dart';
import 'package:librrr_management/features/dash%20board/pages/web%20screen/web_src_dashboard.dart';
import 'package:librrr_management/features/dash%20board/widgets/home_functions.dart';
import 'package:shimmer/shimmer.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _scheduled = false;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isWeb = constraints.maxWidth > 600;
            if (!_scheduled) {
              _scheduled = true;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                final navigator = Navigator.of(context);
                Future.delayed(const Duration(seconds: 3), () {
                  if (!mounted) return;
                  navigator.pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => isWeb
                          ? const WebDashboardScreen()
                          : const MobileHomeScreen(),
                    ),
                  );
                });
              });
            }

            return Shimmer.fromColors(
              baseColor: c.surfaceContainerHigh,
              highlightColor: c.surfaceContainerHighest,
              direction: ShimmerDirection.ltr,
              period: const Duration(milliseconds: 1400),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 190,
                              height: 22,
                              decoration: BoxDecoration(
                                color: c.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              width: 140,
                              height: 14,
                              decoration: BoxDecoration(
                                color: c.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: c.surfaceContainerHigh,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    Expanded(
                      child: GridView.count(
                        crossAxisCount: isWeb ? 4 : 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: isWeb ? 1.3 : 1.15,
                        children: List.generate(
                          8,
                          (_) => const ShimmerDashBoardContainer(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
