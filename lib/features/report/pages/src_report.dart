import 'package:material_ui/material_ui.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/report/controllers/report_utils.dart';
import 'package:librrr_management/data/models/books/books%20_class.dart';
import 'package:librrr_management/data/models/borrowed_books/borrowed_book_class.dart';
import 'package:librrr_management/data/models/members/members_class.dart';
import 'package:librrr_management/features/report/widget/report_container.dart';
import 'package:librrr_management/features/settings/page/src_setting.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/features/report/widget/report_charts_container.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  int? totalBook;
  int? memberCount;
  int? availableBook;
  int? borrowedBookCount;
  String? totalFineAmount;

  @override
  void initState() {
    super.initState();
    loading();
  }

  void loading() {
    final bookBox = Hive.box<BooksClass>('booksDetials');
    final borrowedBox = Hive.box<BorrowedBookClass>('borrowedBooks');
    final memberBox = Hive.box<MemberClass>('members');
    final int borrowedBook = borrowedBox.length;
    final int bookLength = bookBox.values.fold(
      0,
      (sum, element) {
        return sum + (int.tryParse(element.numberOfBooks) ?? 0);
      },
    );
    setState(() {
      totalBook = bookLength;
      availableBook =
          borrowedBook == 0 ? bookLength : (bookLength - borrowedBook);
      memberCount = memberBox.length;
      borrowedBookCount = borrowedBook;
    });
    totalFineAmount = ReportUtils.fineAmountCalculate(context);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      backgroundColor: c.background,
      appBar: AppBarForAll(
        appBarTitle: 'Report',
        navToBorrow: false,
        actions: [
          IconButton(
            onPressed: () => navigateTo(const SettingScreen(), context),
            icon: Icon(Icons.settings_outlined, color: c.onSurface, size: 22),
          ),
        ],
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        final bool isWeb = constraints.maxWidth > 900;
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Library Report',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Analytics and insights for ${DateFormat('MMMM d').format(DateTime.now())}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 20),
              Text(
                'Overview',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              ReportOverviewSection(
                isWeb: isWeb,
                totalBook: totalBook ?? 0,
                memberCount: memberCount ?? 0,
                availableBook: availableBook ?? 0,
                borrowedBookCount: borrowedBookCount ?? 0,
                totalFineAmount: totalFineAmount ?? '0',
              ),
              const SizedBox(height: 24),
              ReportBorrowMonthlyChart(isWeb: isWeb),
              const SizedBox(height: 20),
              ReportBorrowWeeklyChart(isWeb: isWeb),
              const SizedBox(height: 20),
              ReportAllBooksChart(isWeb: isWeb),
              const SizedBox(height: 24),
            ],
          ),
        );
      }),
    );
  }
}
