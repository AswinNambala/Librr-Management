import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Widget buildSectionCard({
      required String title,
      required IconData icon,
      required Widget child,
    }) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: c.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: c.primary),
                const SizedBox(width: 8),
                Text(title, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      );
    }

    const features = [
      'Add, edit, delete books and members',
      'Record borrow and return dates',
      'View available and borrowed books',
      'Works offline without internet',
      'Built using Flutter and Hive',
    ];

    return Scaffold(
      backgroundColor: c.background,
      appBar: const AppBarForAll(
        appBarTitle: 'About',
        navToBorrow: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              children: [
                Container(
                  height: 96,
                  width: 96,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: c.primaryContainer,
                    border: Border.all(color: c.outlineVariant),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/logo for librr1.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Librr Management',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: c.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: c.outlineVariant),
                  ),
                  child: Text('Version 2.1.2', style: context.monoStyle),
                ),
                const SizedBox(height: 24),
                buildSectionCard(
                  title: 'About the App',
                  icon: Icons.info_outline_rounded,
                  child: Text(
                    'This app helps manage library books, members, and borrowing activities. '
                    'You can track available books, borrowed books, late returns, and member details easily in one place.',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(height: 1.5),
                  ),
                ),
                const SizedBox(height: 14),
                buildSectionCard(
                  title: 'Key Features',
                  icon: Icons.auto_awesome_outlined,
                  child: Column(
                    children: features
                        .map(
                          (f) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.check_circle_rounded,
                                    size: 18, color: c.primary),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(f,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 14),
                buildSectionCard(
                  title: 'Developer Info',
                  icon: Icons.code_rounded,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Developed By : Aswin Nambala',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Email ID : uanachu8271@gmail.com',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                buildSectionCard(
                  title: 'Privacy',
                  icon: Icons.verified_user_outlined,
                  child: Text(
                    'This app keeps your data private by storing it only on your device.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(height: 14),
                buildSectionCard(
                  title: 'Payment Details',
                  icon: Icons.account_balance_outlined,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SelectableText(
                        'UPI ID : 9633173658@superyes',
                        style: context.monoStyle.copyWith(color: c.onSurface),
                      ),
                      const SizedBox(height: 6),
                      Text('Bank Name : Federal Bank',
                          style: Theme.of(context).textTheme.bodySmall),
                      const SizedBox(height: 4),
                      Text('Bank Account Number : 111901154778',
                          style: context.monoStyle),
                      const SizedBox(height: 4),
                      Text('IFSC : FDRL0001119', style: context.monoStyle),
                    ],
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
