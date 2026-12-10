import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hive/hive.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/report/controllers/report_utils.dart';
import 'package:librrr_management/data/models/borrowed_books/borrowed_book_class.dart';

class ReportBorrowMonthlyChart extends StatefulWidget {
  final bool isWeb;
  const ReportBorrowMonthlyChart({super.key, required this.isWeb});

  @override
  State<ReportBorrowMonthlyChart> createState() => _ReportBorrowChartState();
}

class _ReportBorrowChartState extends State<ReportBorrowMonthlyChart> {
  late List<FlSpot> monthlyData;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final box = Hive.box<BorrowedBookClass>('borrowedBooks');
    monthlyData = ReportUtils.borrowedBooksMonthlyData(box, context);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double maxVal = monthlyData.isEmpty
        ? 4
        : monthlyData.map((e) => e.y).reduce((a, b) => a > b ? a : b) + 4;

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
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: c.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.show_chart_rounded,
                    color: c.onPrimaryContainer, size: 18),
              ),
              const SizedBox(width: 10),
              Text('Monthly Borrowing Trends',
                  style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              height: widget.isWeb ? 320 : 250,
              width: widget.isWeb ? 1100 : 720,
              child: Padding(
                padding: const EdgeInsets.only(top: 8, right: 16),
                child: LineChart(
                  LineChartData(
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 1,
                      getDrawingHorizontalLine: (_) => FlLine(
                        color: c.outlineVariant,
                        strokeWidth: 1,
                      ),
                    ),
                    titlesData: FlTitlesData(
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          reservedSize: 28,
                          getTitlesWidget: (value, meta) {
                            const months = [
                              'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
                              'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
                            ];
                            if (value >= 0 && value < months.length) {
                              return SideTitleWidget(
                                space: 8,
                                axisSide: meta.axisSide,
                                child: Text(
                                  months[value.toInt()],
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              );
                            }
                            return const SizedBox();
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          reservedSize: 28,
                          getTitlesWidget: (value, meta) => SideTitleWidget(
                            space: 8,
                            axisSide: meta.axisSide,
                            child: Text(
                              value.toInt().toString(),
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ),
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    minX: 0,
                    maxX: 11,
                    minY: 0,
                    maxY: maxVal,
                    lineBarsData: [
                      LineChartBarData(
                        spots: monthlyData,
                        isCurved: true,
                        color: c.primary,
                        barWidth: 2.5,
                        isStrokeCapRound: true,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (_, __, ___, ____) =>
                              FlDotCirclePainter(
                            radius: 3.5,
                            color: c.primary,
                            strokeWidth: 2,
                            strokeColor: c.surfaceContainerLowest,
                          ),
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              c.primary.withValues(alpha: 0.22),
                              c.primary.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.circle, color: c.primary, size: 10),
              const SizedBox(width: 6),
              Text('Books Borrowed',
                  style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
        ],
      ),
    );
  }
}

class ReportBorrowWeeklyChart extends StatefulWidget {
  final bool isWeb;
  const ReportBorrowWeeklyChart({super.key, required this.isWeb});

  @override
  State<ReportBorrowWeeklyChart> createState() =>
      _ReportBorrowWeeklyChartState();
}

class _ReportBorrowWeeklyChartState extends State<ReportBorrowWeeklyChart> {
  late List<FlSpot> weeklyData;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final box = Hive.box<BorrowedBookClass>('borrowedBooks');
    weeklyData = ReportUtils.borrowedBooksWeeklyData(box, context);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final double maxVal = weeklyData.isEmpty
        ? 4
        : weeklyData.map((e) => e.y).reduce((a, b) => a > b ? a : b) + 4;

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
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: c.secondaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.bar_chart_rounded,
                    color: c.onSecondaryContainer, size: 18),
              ),
              const SizedBox(width: 10),
              Text('Weekly Activity',
                  style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: widget.isWeb ? 1100 : 520,
              height: widget.isWeb ? 320 : 240,
              child: Padding(
                padding: const EdgeInsets.only(top: 8, right: 16),
                child: LineChart(
                  LineChartData(
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 1,
                      getDrawingHorizontalLine: (_) => FlLine(
                        color: c.outlineVariant,
                        strokeWidth: 1,
                      ),
                    ),
                    titlesData: FlTitlesData(
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          reservedSize: 28,
                          getTitlesWidget: (value, meta) {
                            const weeks = [
                              'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
                            ];
                            if (value >= 0 && value < weeks.length) {
                              return SideTitleWidget(
                                space: 8,
                                axisSide: meta.axisSide,
                                child: Text(
                                  weeks[value.toInt()],
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              );
                            }
                            return const SizedBox();
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          reservedSize: 28,
                          getTitlesWidget: (value, meta) => SideTitleWidget(
                            space: 8,
                            axisSide: meta.axisSide,
                            child: Text(
                              value.toInt().toString(),
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ),
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    minX: 0,
                    maxX: 6,
                    minY: 0,
                    maxY: maxVal,
                    lineBarsData: [
                      LineChartBarData(
                        spots: weeklyData,
                        isCurved: true,
                        color: c.secondary,
                        barWidth: 2.5,
                        isStrokeCapRound: true,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (_, __, ___, ____) =>
                              FlDotCirclePainter(
                            radius: 3.5,
                            color: c.secondary,
                            strokeWidth: 2,
                            strokeColor: c.surfaceContainerLowest,
                          ),
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              c.secondary.withValues(alpha: 0.25),
                              c.secondary.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.circle, color: c.secondary, size: 10),
              const SizedBox(width: 6),
              Text('Books Borrowed',
                  style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
        ],
      ),
    );
  }
}

class ReportAllBooksChart extends StatefulWidget {
  final bool isWeb;
  const ReportAllBooksChart({super.key, required this.isWeb});

  @override
  State<ReportAllBooksChart> createState() => _ReportAllBooksChartState();
}

class _ReportAllBooksChartState extends State<ReportAllBooksChart> {
  List<String> genreList = [
    'Supernatural',
    'Romance',
    'Travel',
    'Personal Development',
    'Comedy',
    'Other'
  ];

  List<PieChartSectionData> genreData = [];
  Map<String, int> genreCount = {};

  @override
  void initState() {
    super.initState();
    loadingData();
  }

  void loadingData() {
    genreCount = ReportUtils.reportFliterBooksGenre(genreList);

    genreData =
        genreCount.entries.where((entry) => entry.value > 0).map((entry) {
      int index = genreList.indexOf(entry.key);
      return PieChartSectionData(
        value: entry.value.toDouble(),
        title: '${entry.value}',
        radius: 56,
        color: ReportUtils.colorList[index],
        titleStyle: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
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
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: c.warningContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.pie_chart_outline_rounded,
                    color: c.onWarningContainer, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Book Categories Distribution',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 240,
            child: Center(
              child: genreData.isEmpty
                  ? Text('No category data yet',
                      style: Theme.of(context).textTheme.bodySmall)
                  : Directionality(
                      textDirection: TextDirection.ltr,
                      child: PieChart(
                        PieChartData(
                          sections: genreData,
                          centerSpaceRadius: 48,
                          sectionsSpace: 3,
                          borderData: FlBorderData(show: false),
                          pieTouchData: PieTouchData(enabled: false),
                        ),
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 10,
            children: List.generate(
              genreList.length,
              (index) => _buildLegendItem(index, genreList[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(int index, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.circle, color: ReportUtils.colorList[index], size: 10),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
