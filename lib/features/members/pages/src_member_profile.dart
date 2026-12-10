import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/members/members_class.dart';
import 'package:librrr_management/features/members/pages/src_edit_members.dart';
import 'package:librrr_management/features/members/providers/member_providers.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';
import 'package:librrr_management/core/helpers/bottom_nav_bar.dart';
import 'package:librrr_management/features/dash%20board/pages/src_home_page.dart';
import 'package:librrr_management/features/members/widget/members_profile_container.dart';

class MemebersProfileScreen extends ConsumerStatefulWidget {
  final MemberClass memberDetails;
  final int membersKey;
  const MemebersProfileScreen(
      {super.key, required this.memberDetails, required this.membersKey});

  @override
  ConsumerState<MemebersProfileScreen> createState() =>
      _MemebersProfileScreenState();
}

class _MemebersProfileScreenState extends ConsumerState<MemebersProfileScreen>
    with TickerProviderStateMixin {
  late TabController tabBarController;

  @override
  void initState() {
    super.initState();
    tabBarController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    tabBarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final memberId = widget.memberDetails.mMembersId;
    final booksInHandAsync = ref.watch(memberBooksInHandProvider(memberId));
    final finishedBooksAsync = ref.watch(memberFinishedBooksProvider(memberId));
    final booksInHandList = booksInHandAsync.asData?.value ?? const [];
    final finishedBookList = finishedBooksAsync.asData?.value ?? const [];
    final fineBookList = memberFineOnlyBooks(finishedBookList);
    final totalFine = memberTotalFine(finishedBookList);
    final remainingDays = memberRemainingDays(widget.memberDetails.mExpireDate);

    return Scaffold(
      backgroundColor: c.background,
      appBar: AppBarForAll(
        appBarTitle: 'Member Profile',
        navToBorrow: false,
        actions: [
          IconButton(
            onPressed: () {
              navigateTo(
                EditMemberScreen(memberEditDetails: widget.memberDetails),
                context,
              );
            },
            icon: Icon(Icons.edit_outlined, color: c.onSurface, size: 22),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 1,
        onTap: (index) {
          clearNavigateToHome(const DashboardScreen(), context);
        },
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isWeb = constraints.maxWidth > 600;
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              children: [
                MemberProfileDetialsSection(
                  isWeb: isWeb,
                  memberDetails: widget.memberDetails,
                  membersKey: widget.membersKey,
                  remainingDays: remainingDays,
                  booksInHand: booksInHandList,
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: CountContainerMember(
                        icon: Icons.menu_book_rounded,
                        iconColor: c.onSecondaryContainer,
                        iconBgColor: c.secondaryContainer,
                        count:
                            '${booksInHandList.length}/${widget.memberDetails.mBooksPerMonth}',
                        head: 'Reading',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CountContainerMember(
                        iconColor: c.onPrimaryContainer,
                        iconBgColor: c.primaryContainer,
                        icon: Icons.bookmark_outline_rounded,
                        count: finishedBookList.length.toString(),
                        head: 'Borrowed',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CountContainerMember(
                        iconColor: c.onErrorContainer,
                        iconBgColor: c.errorContainer,
                        icon: Icons.account_balance_wallet_outlined,
                        count: '₹$totalFine',
                        head: 'Total Fine',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                MemberProfileTabBar(tabControl: tabBarController),
                const SizedBox(height: 12),
                Expanded(
                  child: TabBarView(
                    controller: tabBarController,
                    children: [
                      MembersProfileCurrentTab(currentBooks: booksInHandList),
                      MembersProfileHistoryTab(finishedBooks: finishedBookList),
                      MembersProfileLateFinesTab(fineBooks: fineBookList),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
