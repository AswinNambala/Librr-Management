import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/requested_books/request_book_class.dart';
import 'package:librrr_management/features/books/widgets/book_add_section.dart';
import 'package:librrr_management/features/request%20book/provider/request_book_provider.dart';
import 'package:librrr_management/features/request%20book/pages/src_list_of_request_book.dart';
import 'package:librrr_management/core/helpers/all_text_form_field.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/helpers/snackbar_for_all.dart';

class RequestBookScreen extends ConsumerStatefulWidget {
  const RequestBookScreen({super.key});

  @override
  ConsumerState<RequestBookScreen> createState() => _RequestBookScreenState();
}

class _RequestBookScreenState extends ConsumerState<RequestBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController rBookName = TextEditingController();
  final TextEditingController rAuthorName = TextEditingController();
  final TextEditingController rLanguage = TextEditingController();

  @override
  void dispose() {
    rBookName.dispose();
    rAuthorName.dispose();
    rLanguage.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final rbooksInfo = RequestBookClass(
      rBookName.text.trim(),
      rAuthorName.text.trim(),
      rLanguage.text.trim(),
    );

    final error = await ref
        .read(requestedBooksListProvider.notifier)
        .addRequest(rbooksInfo);
    if (!mounted) return;

    if (error != null) {
      SnackBarForAll.showError(context, error);
      return;
    }

    SnackBarForAll.showSuccess(context, 'Successfully added');
    Navigator.of(context).pushReplacement(PageRouteBuilder(
      pageBuilder: (context, anim1, anim2) => const ListOfRequestBook(),
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: c.background,
      appBar:
          const AppBarForAll(appBarTitle: 'Request Book', navToBorrow: false),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: c.outlineVariant),
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: c.warningContainer,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          Icons.post_add_rounded,
                          size: 28,
                          color: c.onWarningContainer,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Center(
                      child: Text(
                        'Log a Book Request',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Center(
                      child: Text(
                        'Add titles requested by members to stock later.',
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 24),
                    AllTextFormField(
                      controller: rBookName,
                      label: 'Book Name',
                      hint: 'Enter book name',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'field is empty';
                        }
                        if (value.length < 3) return 'Atleast 3 letter needed';
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    AllTextFormField(
                      controller: rAuthorName,
                      label: 'Author Name',
                      hint: 'Enter author name',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'field is empty';
                        }
                        if (value.length < 3) return 'Atleast 3 letter needed';
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    AllTextFormField(
                      controller: rLanguage,
                      label: 'Language',
                      hint: 'Select book language',
                      readOnly: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Select a language';
                        }
                        return null;
                      },
                      onTap: () => addBookSelectLanguage(context, (language) {
                        setState(() {
                          rLanguage.text = language;
                        });
                      }),
                    ),
                    const SizedBox(height: 28),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _onSave,
                            child: const Text('Save Request'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
