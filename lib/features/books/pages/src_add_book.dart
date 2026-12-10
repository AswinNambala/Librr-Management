import 'dart:typed_data';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/books/books%20_class.dart';
import 'package:librrr_management/data/models/requested_books/request_book_class.dart';
import 'package:librrr_management/features/books/controllers/books_utils.dart';
import 'package:librrr_management/features/books/providers/book_providers.dart';
import 'package:librrr_management/features/books/widgets/book_add_section.dart';
import 'package:librrr_management/core/helpers/all_text_form_field.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/helpers/snackbar_for_all.dart';
import 'package:librrr_management/features/books/pages/src_list_of_books.dart';

class AddBooks extends ConsumerStatefulWidget {
  final RequestBookClass? reBookDetails;
  const AddBooks({super.key, this.reBookDetails});

  @override
  ConsumerState<AddBooks> createState() => _AddBooksState();
}

class _AddBooksState extends ConsumerState<AddBooks> {
  final _formKey = GlobalKey<FormState>();

  Uint8List? bookImageFile;
  final TextEditingController bName = TextEditingController();
  final TextEditingController bAuthorName = TextEditingController();
  final TextEditingController bLanguage = TextEditingController();
  final TextEditingController bNumberOfBooks = TextEditingController();
  final TextEditingController bPrice = TextEditingController();
  final TextEditingController bGenere = TextEditingController();
  final TextEditingController bBooksId = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.reBookDetails != null) {
      bName.text = widget.reBookDetails!.rBookName;
      bAuthorName.text = widget.reBookDetails!.rAuthorName;
      bLanguage.text = widget.reBookDetails!.rLanguage;
    }
  }

  @override
  void dispose() {
    bName.dispose();
    bAuthorName.dispose();
    bLanguage.dispose();
    bNumberOfBooks.dispose();
    bPrice.dispose();
    bGenere.dispose();
    bBooksId.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (bLanguage.text.trim().isEmpty ||
        bGenere.text.trim().isEmpty ||
        bBooksId.text.trim().isEmpty) {
      SnackBarForAll.showError(
          context, 'Please select language, genre and a book id');
      return;
    }

    final newBook = BooksClass(
      bookImageFile,
      bName.text.trim(),
      bAuthorName.text.trim(),
      bLanguage.text.trim(),
      bNumberOfBooks.text.trim(),
      bGenere.text.trim(),
      bPrice.text.trim(),
      bBooksId.text.trim(),
    );

    final error = await ref.read(booksListProvider.notifier).addBook(newBook);
    if (!mounted) return;

    if (error != null) {
      SnackBarForAll.showError(context, error);
      return;
    }

    SnackBarForAll.showSuccess(context, 'New book is added to book shelf');
    Navigator.of(context).pushReplacement(PageRouteBuilder(
      pageBuilder: (context, anim1, anim2) => const ListOfBooks(),
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      backgroundColor: c.background,
      appBar: const AppBarForAll(
        appBarTitle: 'Add Book Details',
        navToBorrow: false,
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () =>
                          BooksUtils.addBookPickBookImage(context, (bytes) {
                        setState(() {
                          bookImageFile = bytes;
                        });
                      }),
                      child: Container(
                        width: 148,
                        height: 148,
                        decoration: BoxDecoration(
                          color: c.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: c.outlineVariant,
                            width: 1.5,
                          ),
                        ),
                        child: bookImageFile == null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: c.primaryContainer,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.add_photo_alternate_outlined,
                                      size: 22,
                                      color: c.onPrimaryContainer,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Add Photo',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(color: c.onSurfaceVariant),
                                  ),
                                ],
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.memory(
                                  bookImageFile!,
                                  fit: BoxFit.cover,
                                  width: 148,
                                  height: 148,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    AllTextFormField(
                      controller: bName,
                      label: 'Book Name',
                      hint: 'Enter book name',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Field is empty';
                        } else if (value.length < 3) {
                          return 'minimum of 3 letter is neccesary';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    AllTextFormField(
                      controller: bAuthorName,
                      label: 'Author Name',
                      hint: 'Enter author name',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Field is empty';
                        } else if (value.length < 3) {
                          return 'minimum of 3 letter is neccesary';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    AllTextFormField(
                      controller: bLanguage,
                      label: 'Language',
                      hint: 'Select language',
                      readOnly: true,
                      onTap: () => addBookSelectLanguage(context, (language) {
                        setState(() {
                          bLanguage.text = language;
                        });
                      }),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: AllTextFormField(
                            controller: bNumberOfBooks,
                            label: 'No. of Books',
                            hint: 'Stock count',
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Field is empty';
                              } else if (int.tryParse(value) == null) {
                                return 'Only numbers are accepted';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AllTextFormField(
                            controller: bPrice,
                            label: 'Book Price (₹)',
                            hint: 'Enter price',
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Field is empty';
                              } else if (int.tryParse(value) == null) {
                                return 'Only numbers are accepted';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    AllTextFormField(
                      controller: bGenere,
                      label: 'Book Genre',
                      readOnly: true,
                      hint: 'Select genre',
                      onTap: () => addBookSelectGenre(context, (genre) {
                        setState(() {
                          bGenere.text = genre;
                        });
                      }),
                    ),
                    const SizedBox(height: 14),
                    AllTextFormField(
                      label: 'Book ID',
                      hint: 'Tap to generate Book ID',
                      controller: bBooksId,
                      isMono: true,
                      suffixIcon: Icon(
                        Icons.auto_awesome_outlined,
                        color: c.primary,
                        size: 20,
                      ),
                      onTap: () => BooksUtils.addBookIdGenerate(context, (id) {
                        setState(() {
                          bBooksId.text = id;
                        });
                      }),
                      readOnly: true,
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
                            child: const Text('Save'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
