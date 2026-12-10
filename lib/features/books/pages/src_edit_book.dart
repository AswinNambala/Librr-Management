import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/books/books%20_class.dart';
import 'package:librrr_management/features/books/controllers/books_utils.dart';
import 'package:librrr_management/features/books/providers/book_providers.dart';
import 'package:librrr_management/core/helpers/all_text_form_field.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/helpers/snackbar_for_all.dart';
import 'package:librrr_management/features/books/pages/src_list_of_books.dart';

class EditBooks extends ConsumerStatefulWidget {
  final BooksClass editBookInfo;
  const EditBooks({required this.editBookInfo, super.key});

  @override
  ConsumerState<EditBooks> createState() => _EditBooksState();
}

class _EditBooksState extends ConsumerState<EditBooks> {
  final _formKey = GlobalKey<FormState>();

  Uint8List? eBookImage;
  late TextEditingController eBookName;
  late TextEditingController eAuthorName;
  late TextEditingController eLanguage;
  late TextEditingController eNumberOfBook;
  late TextEditingController eGenre;
  late TextEditingController ePrice;
  late TextEditingController eBookId;

  @override
  void initState() {
    super.initState();
    final book = widget.editBookInfo;
    eBookImage = book.imageBook;
    eBookName = TextEditingController(text: book.booksName);
    eAuthorName = TextEditingController(text: book.authorName);
    eLanguage = TextEditingController(text: book.language);
    eNumberOfBook = TextEditingController(text: book.numberOfBooks);
    eGenre = TextEditingController(text: book.booksGenre);
    ePrice = TextEditingController(text: book.booksPrice);
    eBookId = TextEditingController(text: book.bookShelf);
  }

  @override
  void dispose() {
    eBookName.dispose();
    eAuthorName.dispose();
    eLanguage.dispose();
    eNumberOfBook.dispose();
    eGenre.dispose();
    ePrice.dispose();
    eBookId.dispose();
    super.dispose();
  }

  Future<void> _onUpdate() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final updatedBook = BooksClass(
      eBookImage,
      eBookName.text.trim(),
      eAuthorName.text.trim(),
      eLanguage.text.trim(),
      eNumberOfBook.text.trim(),
      eGenre.text.trim(),
      ePrice.text.trim(),
      eBookId.text.trim(),
    );

    final error = await ref
        .read(booksListProvider.notifier)
        .updateBook(widget.editBookInfo, updatedBook);
    if (!mounted) return;

    if (error != null) {
      SnackBarForAll.showError(context, error);
      return;
    }

    SnackBarForAll.showSuccess(context, 'Book updation successfully');
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const ListOfBooks()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      backgroundColor: c.background,
      appBar: const AppBarForAll(
        appBarTitle: 'Edit Book',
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
                      onTap: () {
                        BooksUtils.editBookImage(
                          context: context,
                          repository: ref.read(booksRepositoryProvider),
                          currentImage: eBookImage,
                          bookInfo: widget.editBookInfo,
                          onImageUpdated: (newImage) {
                            setState(() {
                              eBookImage = newImage;
                            });
                          },
                        );
                      },
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            height: 168,
                            width: 128,
                            decoration: BoxDecoration(
                              color: c.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: c.outlineVariant),
                            ),
                            child: eBookImage != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(13),
                                    child: Image.memory(
                                      eBookImage!,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : Icon(Icons.menu_book_rounded,
                                    size: 48, color: c.onSurfaceVariant),
                          ),
                          Positioned(
                            right: -6,
                            bottom: -6,
                            child: Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: c.primary,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: c.background, width: 2),
                              ),
                              child: Icon(Icons.edit_rounded,
                                  size: 16, color: c.onPrimary),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    AllTextFormField(
                      controller: eNumberOfBook,
                      label: 'Stock Quantity',
                      hint: 'Update the stock',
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
                    const SizedBox(height: 14),
                    AllTextFormField(
                      controller: ePrice,
                      label: 'Book Price (₹)',
                      hint: 'Enter new price',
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
                    const SizedBox(height: 20),
                    const Divider(),
                    const SizedBox(height: 14),
                    AllTextFormField(
                        controller: eBookName,
                        label: 'Book Name',
                        readOnly: true),
                    const SizedBox(height: 12),
                    AllTextFormField(
                        controller: eAuthorName,
                        label: 'Author Name',
                        readOnly: true),
                    const SizedBox(height: 12),
                    AllTextFormField(
                        controller: eLanguage,
                        label: 'Language',
                        readOnly: true),
                    const SizedBox(height: 12),
                    AllTextFormField(
                        controller: eGenre, label: 'Genre', readOnly: true),
                    const SizedBox(height: 12),
                    AllTextFormField(
                      controller: eBookId,
                      label: 'Book ID',
                      readOnly: true,
                      isMono: true,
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
                            onPressed: _onUpdate,
                            child: const Text('Update'),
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
