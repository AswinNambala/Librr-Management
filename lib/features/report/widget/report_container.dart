import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/dash%20board/widgets/home_functions.dart';

class ReportContainer extends StatelessWidget {
  final String titleText;
  final String subText;
  final String trailText;
  const ReportContainer({
    super.key,
    required this.titleText,
    required this.subText,
    required this.trailText,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.outlineVariant),
      ),
      child: ListTile(
        title: Text(titleText, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(subText, style: Theme.of(context).textTheme.bodySmall),
        trailing: Text(trailText, style: Theme.of(context).textTheme.labelLarge),
      ),
    );
  }
}

class ReportOverviewSection extends StatefulWidget {
  final int? totalBook;
  final int? memberCount;
  final int? availableBook;
  final int? borrowedBookCount;
  final String? totalFineAmount;
  final bool isWeb;
  const ReportOverviewSection({
    super.key,
    required this.isWeb,
    required this.totalBook,
    required this.memberCount,
    required this.availableBook,
    required this.borrowedBookCount,
    required this.totalFineAmount,
  });

  @override
  State<ReportOverviewSection> createState() => _ReportOverviewSectionState();
}

class _ReportOverviewSectionState extends State<ReportOverviewSection> {
  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final cards = [
      DashBoardContainer(
        icon: Icons.menu_book_rounded,
        boxColor: c.onPrimaryContainer,
        iconBgColor: c.primaryContainer,
        subHead: 'Total Books',
        count: (widget.totalBook ?? 0).toString(),
      ),
      DashBoardContainer(
        icon: Icons.groups_rounded,
        boxColor: c.onSecondaryContainer,
        iconBgColor: c.secondaryContainer,
        subHead: 'Members',
        count: (widget.memberCount ?? 0).toString(),
      ),
      DashBoardContainer(
        icon: Icons.assignment_returned_outlined,
        boxColor: c.onWarningContainer,
        iconBgColor: c.warningContainer,
        subHead: 'Books Borrowed',
        count: (widget.borrowedBookCount ?? 0).toString(),
      ),
      DashBoardContainer(
        icon: Icons.account_balance_wallet_outlined,
        boxColor: c.onErrorContainer,
        iconBgColor: c.errorContainer,
        subHead: 'Total Fine',
        count: widget.totalFineAmount != null
            ? '₹${widget.totalFineAmount}'
            : '₹0',
      ),
    ];

    if (widget.isWeb) {
      return GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 4,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 1.35,
        children: cards,
      );
    }

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: cards[0]),
            const SizedBox(width: 12),
            Expanded(child: cards[1]),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: cards[2]),
            const SizedBox(width: 12),
            Expanded(child: cards[3]),
          ],
        ),
      ],
    );
  }
}
