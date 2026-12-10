import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';

class PlanContainer extends StatelessWidget {
  final String planHead;
  final String planPrice;
  final String? priceSubtitle;
  final String? badgeText;
  final bool isHighlighted;
  final String planDetails1;
  final String planDetails2;
  final String planDetails3;
  final IconData? planIcons;

  const PlanContainer({
    required this.planHead,
    required this.planPrice,
    this.priceSubtitle,
    this.badgeText,
    this.isHighlighted = false,
    this.planIcons,
    required this.planDetails1,
    required this.planDetails2,
    required this.planDetails3,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isHighlighted ? c.primary : c.outlineVariant,
          width: isHighlighted ? 2 : 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (badgeText != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: c.primaryContainer,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star_rounded,
                              size: 14,
                              color: c.onPrimaryContainer,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              badgeText!,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: c.onPrimaryContainer,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                    Row(
                      children: [
                        if (planIcons != null) ...[
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: isHighlighted
                                  ? c.primaryContainer
                                  : c.secondaryContainer,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              planIcons,
                              size: 18,
                              color: isHighlighted
                                  ? c.onPrimaryContainer
                                  : c.onSecondaryContainer,
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                        Flexible(
                          child: Text(
                            planHead,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color:
                          isHighlighted ? c.primary : c.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      planPrice,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: isHighlighted ? c.onPrimary : c.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                  if (priceSubtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      priceSubtitle!,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 14),
          _PlanDetailRow(text: planDetails1),
          const SizedBox(height: 10),
          _PlanDetailRow(text: planDetails2),
          const SizedBox(height: 10),
          _PlanDetailRow(text: planDetails3),
        ],
      ),
    );
  }
}

class _PlanDetailRow extends StatelessWidget {
  final String text;
  const _PlanDetailRow({required this.text});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.check_circle_rounded, color: c.primary, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
