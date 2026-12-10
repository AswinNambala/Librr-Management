import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/const_value.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/members/widget/members_plan_container.dart';

class MembershipPlan extends StatelessWidget {
  const MembershipPlan({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      backgroundColor: c.background,
      appBar: const AppBarForAll(
        appBarTitle: 'Membership Plans',
        navToBorrow: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose a Plan',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  'Select a library membership tier to view or assign to a member.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 18),
                InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    Navigator.pop(context, 'Base Plan');
                  },
                  child: const PlanContainer(
                    planHead: 'Base Plan',
                    planIcons: Icons.auto_stories_outlined,
                    planPrice: '₹199',
                    priceSubtitle: '₹199 / month',
                    planDetails1: '30 days validity',
                    planDetails2: 'Maximum $basePlanBookCount books per month',
                    planDetails3: 'Ideal for short-term readers',
                  ),
                ),
                const SizedBox(height: 16),
                InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    Navigator.pop(context, 'Standard Plan');
                  },
                  child: const PlanContainer(
                    planHead: 'Standard Plan',
                    badgeText: 'Best Value',
                    isHighlighted: true,
                    planIcons: Icons.star_rate_rounded,
                    planPrice: '₹449',
                    priceSubtitle: 'about ₹150 / month',
                    planDetails1: '90 days validity',
                    planDetails2:
                        'Maximum $standardPlanBookCount books per month',
                    planDetails3: 'Best value for regular readers',
                  ),
                ),
                const SizedBox(height: 16),
                InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    Navigator.pop(context, 'Premium Plan');
                  },
                  child: const PlanContainer(
                    planHead: 'Premium Plan',
                    badgeText: 'Annual Plan',
                    planIcons: Icons.workspace_premium_rounded,
                    planPrice: '₹999',
                    priceSubtitle: 'about ₹83 / month',
                    planDetails1: '365 days validity',
                    planDetails2: 'Maximum $maximumBookCount books per month',
                    planDetails3: 'Perfect for long-term frequent readers',
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
