import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/borrowed_books/borrowed_book_class.dart';
import 'package:librrr_management/features/late_entry/provider/late_entry_provider.dart';
import 'package:librrr_management/features/members/widget/add_members.dart';
import 'package:librrr_management/core/helpers/all_text_form_field.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/helpers/snackbar_for_all.dart';

class LateEntryBooks extends ConsumerStatefulWidget {
  final BorrowedBookClass borrowedBookDetails;
  const LateEntryBooks({super.key, required this.borrowedBookDetails});

  @override
  ConsumerState<LateEntryBooks> createState() => _LateEntryBooksState();
}

class _LateEntryBooksState extends ConsumerState<LateEntryBooks> {
  final TextEditingController lMembersId = TextEditingController();
  final TextEditingController lMemberName = TextEditingController();
  final TextEditingController lOrgReturnDate = TextEditingController();
  final TextEditingController lReturnDate = TextEditingController();
  final TextEditingController lLateAmount = TextEditingController();
  bool paymentCompleted = false;

  @override
  void initState() {
    super.initState();
    lMemberName.text = widget.borrowedBookDetails.memberName;
    lMembersId.text = widget.borrowedBookDetails.memberId;
    lOrgReturnDate.text = widget.borrowedBookDetails.returnDate;
    _calculateFine();
  }

  @override
  void dispose() {
    lMembersId.dispose();
    lMemberName.dispose();
    lOrgReturnDate.dispose();
    lReturnDate.dispose();
    lLateAmount.dispose();
    super.dispose();
  }

  void _calculateFine() {
    final amount = lateEntryFineAmount(widget.borrowedBookDetails.returnDate);
    lLateAmount.text = amount > 0 ? '$amount' : 'No Fine';
  }

  Future<void> _onFinePaid() async {
    if (lReturnDate.text.isEmpty ||
        lMembersId.text.isEmpty ||
        lMemberName.text.isEmpty ||
        lOrgReturnDate.text.isEmpty ||
        lLateAmount.text.isEmpty) {
      SnackBarForAll.showError(context, 'All field is not completed');
      return;
    }

    final error =
        await ref.read(lateEntryNotifierProvider.notifier).finalizeLateReturn(
              borrowedBook: widget.borrowedBookDetails,
              returnedByMemberId: lMembersId.text,
              returnedByMemberName: lMemberName.text,
              fineAmountText: lLateAmount.text,
              returnDateText: lReturnDate.text,
            );

    if (!mounted) return;

    if (error != null) {
      SnackBarForAll.showError(context, error);
      return;
    }

    SnackBarForAll.showSuccess(context, 'Successfully paid fine');
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      backgroundColor: c.background,
      appBar: const AppBarForAll(
        appBarTitle: 'Late Book Entry',
        navToBorrow: false,
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: c.errorContainer,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: c.error.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.warning_amber_rounded,
                            color: c.onErrorContainer, size: 22),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Overdue Return · Calculated fine: ₹${lLateAmount.text} (₹5 / day)',
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(color: c.onErrorContainer),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Loan Summary',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 10),
                  AllTextFormField(
                    controller: lMemberName,
                    label: 'Member Name',
                    readOnly: true,
                  ),
                  const SizedBox(height: 12),
                  AllTextFormField(
                    controller: lMembersId,
                    label: 'Member ID',
                    readOnly: true,
                    isMono: true,
                  ),
                  const SizedBox(height: 12),
                  AllTextFormField(
                    controller: lOrgReturnDate,
                    label: 'Original Return Date',
                    readOnly: true,
                  ),
                  const SizedBox(height: 20),
                  Text('Return & Fine Calculation',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 10),
                  AllTextFormField(
                    controller: lReturnDate,
                    label: 'Actual Returned Date',
                    hint: 'Tap to fill today\'s date',
                    readOnly: true,
                    suffixIcon: Icon(Icons.today_rounded,
                        size: 20, color: c.primary),
                    onTap: () {
                      setState(() {
                        final todaysDate = DateTime.now();
                        final formatter = DateFormat('dd-MM-yyyy');
                        lReturnDate.text = formatter.format(todaysDate);
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  AllTextFormField(
                    controller: lLateAmount,
                    label: 'Fine Amount (₹)',
                    hint: 'Fine amount',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  if (paymentCompleted)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: c.successContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.check_circle_outline_rounded,
                              color: c.onSuccessContainer, size: 22),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Fine payment completed',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: c.onSuccessContainer),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      if (!paymentCompleted)
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () async {
                              bool cases = await bottomsheetforPayment(context);
                              if (!mounted) return;
                              if (cases) {
                                setState(() {
                                  paymentCompleted = true;
                                });
                              }
                            },
                            child: const Text('Collect Payment'),
                          ),
                        ),
                      if (paymentCompleted)
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _onFinePaid,
                            child: const Text('Fine Paid'),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
