import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/members/controllers/member_utils.dart';
import 'package:librrr_management/data/models/borrowed_books/borrowed_book_class.dart';
import 'package:librrr_management/data/models/finished_books/finished_book_class.dart';
import 'package:librrr_management/data/models/members/members_class.dart';
import 'package:librrr_management/core/helpers/menu_options.dart';

class CountContainerMember extends StatelessWidget {
  final Color iconColor;
  final Color? iconBgColor;
  final IconData icon;
  final String count;
  final String head;
  const CountContainerMember({
    super.key,
    required this.iconColor,
    this.iconBgColor,
    required this.icon,
    required this.count,
    required this.head,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
        border: Border.all(color: c.outlineVariant),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: iconBgColor ?? iconColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(height: 8),
          Text(
            count,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            head,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}

class MemberProfileTabBar extends StatelessWidget {
  final TabController tabControl;
  const MemberProfileTabBar({super.key, required this.tabControl});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: c.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: c.outlineVariant),
      ),
      child: TabBar(
        controller: tabControl,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: c.primary,
          borderRadius: BorderRadius.circular(9),
        ),
        labelColor: c.onPrimary,
        unselectedLabelColor: c.onSurfaceVariant,
        labelStyle: Theme.of(context).textTheme.labelLarge,
        unselectedLabelStyle: Theme.of(context).textTheme.labelLarge,
        tabs: const [
          Tab(height: 38, text: 'Current'),
          Tab(height: 38, text: 'History'),
          Tab(height: 38, text: 'Fine'),
        ],
      ),
    );
  }
}

class MembersProfileCurrentTab extends StatefulWidget {
  final List<BorrowedBookClass> currentBooks;
  const MembersProfileCurrentTab({super.key, required this.currentBooks});

  @override
  State<MembersProfileCurrentTab> createState() =>
      _MembersProfileCurrentTabState();
}

class _MembersProfileCurrentTabState extends State<MembersProfileCurrentTab> {
  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (widget.currentBooks.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.library_books_outlined, size: 42, color: c.outline),
            const SizedBox(height: 12),
            Text('Currently No Borrowed Books',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text('This member has returned all books',
                style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: widget.currentBooks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final books = widget.currentBooks[index];
        return Material(
          color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: c.outlineVariant),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () =>
                MemberUtils.membersOpenBooksProfile(books.bookId, context),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              leading: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: c.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.menu_book_rounded,
                    color: c.onPrimaryContainer, size: 20),
              ),
              title: Text(books.bookName,
                  style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(books.bookId, style: context.monoStyle),
              trailing: Text(books.returnDate,
                  style: Theme.of(context).textTheme.bodySmall),
            ),
          ),
        );
      },
    );
  }
}

class MembersProfileHistoryTab extends StatefulWidget {
  final List<FinishedBookClass> finishedBooks;
  const MembersProfileHistoryTab({super.key, required this.finishedBooks});

  @override
  State<MembersProfileHistoryTab> createState() =>
      _MembersProfileHistoryTabState();
}

class _MembersProfileHistoryTabState extends State<MembersProfileHistoryTab> {
  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (widget.finishedBooks.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.history_rounded, size: 42, color: c.outline),
            const SizedBox(height: 12),
            Text('No Reading History',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              'This member hasn\'t completed any book borrowing yet',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: widget.finishedBooks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final books = widget.finishedBooks[index];
        return Material(
          color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: c.outlineVariant),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () =>
                MemberUtils.membersOpenBooksProfile(books.bookId, context),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              leading: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: c.secondaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.menu_book_rounded,
                    color: c.onSecondaryContainer, size: 20),
              ),
              title: Text(books.bookName,
                  style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(books.bookReturnedDate,
                  style: Theme.of(context).textTheme.bodySmall),
            ),
          ),
        );
      },
    );
  }
}

class MembersProfileLateFinesTab extends StatefulWidget {
  final List<FinishedBookClass> fineBooks;
  const MembersProfileLateFinesTab({super.key, required this.fineBooks});

  @override
  State<MembersProfileLateFinesTab> createState() =>
      _MembersProfileLateFinesTabState();
}

class _MembersProfileLateFinesTabState
    extends State<MembersProfileLateFinesTab> {
  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (widget.fineBooks.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.account_balance_wallet_outlined,
                size: 42, color: c.outline),
            const SizedBox(height: 12),
            Text('No Fine', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              'This member has a clean record with no late fine',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: widget.fineBooks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final books = widget.fineBooks[index];
        return Material(
          color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: c.outlineVariant),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () =>
                MemberUtils.membersOpenBooksProfile(books.bookId, context),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              leading: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: c.errorContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.warning_amber_rounded,
                    color: c.onErrorContainer, size: 20),
              ),
              title: Text(books.bookName,
                  style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(books.memberName,
                  style: Theme.of(context).textTheme.bodySmall),
              trailing: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: c.errorContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '₹${books.fineAmount}',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: c.onErrorContainer,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

void memberProfileDetialsBottomSheet(BuildContext context, MemberClass member,
    int keyIndex, String remianingDate, List<BorrowedBookClass> booksInHand) {
  final c = context.appColors;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: c.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: c.outlineVariant,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 18),
              Text('Member Profile',
                  style: Theme.of(sheetContext).textTheme.headlineSmall),
              const SizedBox(height: 20),
              Row(
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: c.primaryContainer,
                    backgroundImage: member.profileImage != null
                        ? MemoryImage(member.profileImage!)
                        : null,
                    child: member.profileImage == null
                        ? Icon(Icons.person_outline_rounded,
                            size: 32, color: c.onPrimaryContainer)
                        : null,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                '${member.mFirstName} ${member.mLastName}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(sheetContext)
                                    .textTheme
                                    .titleLarge,
                              ),
                            ),
                            MemberProfileOptionMenu(
                              account: member,
                              index: keyIndex,
                              booksInHand: booksInHand,
                            ),
                          ],
                        ),
                        Text(member.mMembersId, style: context.monoStyle),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(),
              _MemberDetailRow(
                  label: 'Phone Number', value: member.mPhoneNumber),
              _MemberDetailRow(label: 'Address', value: member.mAddress),
              _MemberDetailRow(label: 'Pincode', value: member.mPincode),
              _MemberDetailRow(label: 'Membership Plan', value: member.mPlan),
              _MemberDetailRow(
                  label: 'Allowed Books',
                  value: '${member.mBooksPerMonth} per month'),
              _MemberDetailRow(
                  label: 'Remaining Days', value: '$remianingDate days'),
            ],
          ),
        ),
      );
    },
  );
}

class _MemberDetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _MemberDetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: c.onSurfaceVariant)),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }
}

Widget buildPaymentOptionButton(BuildContext context, String label,
    {IconData? icon}) {
  final c = context.appColors;
  return Container(
    height: 54,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(14),
      color: c.surfaceContainerLow,
      border: Border.all(color: c.outlineVariant),
    ),
    child: Row(
      children: [
        if (icon != null) ...[
          Icon(icon, color: c.primary, size: 22),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.titleMedium),
        ),
        Icon(Icons.chevron_right_rounded, color: c.onSurfaceVariant),
      ],
    ),
  );
}

class MemberProfileDetialsSection extends StatefulWidget {
  final bool isWeb;
  final MemberClass memberDetails;
  final int membersKey;
  final int? remainingDays;
  final List<BorrowedBookClass> booksInHand;
  const MemberProfileDetialsSection({
    super.key,
    required this.isWeb,
    required this.memberDetails,
    required this.membersKey,
    required this.remainingDays,
    required this.booksInHand,
  });

  @override
  State<MemberProfileDetialsSection> createState() =>
      _MemberProfileDetialsSectionState();
}

class _MemberProfileDetialsSectionState
    extends State<MemberProfileDetialsSection> {
  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isActive = (widget.remainingDays ?? -1) > 1;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: c.primaryContainer,
            backgroundImage: widget.memberDetails.profileImage != null
                ? MemoryImage(widget.memberDetails.profileImage!)
                : null,
            child: widget.memberDetails.profileImage == null
                ? Icon(Icons.person_outline_rounded,
                    size: 34, color: c.onPrimaryContainer)
                : null,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${widget.memberDetails.mFirstName} ${widget.memberDetails.mLastName}',
                        style: Theme.of(context).textTheme.titleLarge,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    MemberProfileOptionMenu(
                      account: widget.memberDetails,
                      index: widget.membersKey,
                      booksInHand: widget.booksInHand,
                    ),
                  ],
                ),
                Text(
                  widget.memberDetails.mMembersId,
                  style: context.monoStyle,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: 2),
                Text(
                  widget.memberDetails.mPhoneNumber,
                  style: Theme.of(context).textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color:
                            isActive ? c.successContainer : c.errorContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isActive
                                ? Icons.check_circle_outline_rounded
                                : Icons.error_outline_rounded,
                            size: 13,
                            color: isActive
                                ? c.onSuccessContainer
                                : c.onErrorContainer,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            isActive ? 'Active' : 'Expired',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: isActive
                                      ? c.onSuccessContainer
                                      : c.onErrorContainer,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () {
                        memberProfileDetialsBottomSheet(
                          context,
                          widget.memberDetails,
                          widget.membersKey,
                          widget.remainingDays?.toString() ?? 'Unknown',
                          widget.booksInHand,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: c.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: c.outlineVariant),
                        ),
                        child: Text(
                          'Details',
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: c.onSurface,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
