import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librrr_management/core/const_value.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/books/providers/book_providers.dart';

// add books select language
Future<void> addBookSelectLanguage(
    BuildContext context, Function(String) onSelected) async {
  bool showTextField = false;
  final TextEditingController langController = TextEditingController();
  final c = context.appColors;

  await showModalBottomSheet(
    isScrollControlled: true,
    context: context,
    backgroundColor: c.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return StatefulBuilder(
        builder: (sheetContext, setModalState) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
            ),
            child: SafeArea(
              child: SizedBox(
                height: MediaQuery.of(sheetContext).size.height * 0.55,
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: c.outlineVariant,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Select Language',
                          style: Theme.of(sheetContext).textTheme.titleLarge,
                        ),
                      ),
                    ),
                    const Divider(),
                    Expanded(
                      child: ListView.separated(
                        separatorBuilder: (_, __) => const Divider(),
                        itemCount: bookLanguage.length + 1,
                        itemBuilder: (context, index) {
                          if (index == bookLanguage.length) {
                            return ListTile(
                              leading: Icon(Icons.add_rounded, color: c.primary),
                              title: Text(
                                'Add New Language',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(color: c.primary),
                              ),
                              onTap: () {
                                setModalState(() {
                                  showTextField = true;
                                });
                              },
                            );
                          }
                          return ListTile(
                            title: Text(
                              bookLanguage[index],
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            onTap: () {
                              Navigator.pop(sheetContext);
                              onSelected(bookLanguage[index]);
                            },
                          );
                        },
                      ),
                    ),
                    if (showTextField)
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: langController,
                                decoration: InputDecoration(
                                  labelText: 'Enter New Language',
                                  filled: true,
                                  fillColor: c.surfaceContainerLowest,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: () {
                                final entered = langController.text.trim();
                                if (entered.isNotEmpty) {
                                  bookLanguage.add(entered);
                                  Navigator.pop(sheetContext);
                                  onSelected(entered);
                                }
                              },
                              child: const Text('Save'),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

// add books select genre sections
Future<void> addBookSelectGenre(
    BuildContext context, Function(String) onSelected) async {
  bool showTextField = false;
  final TextEditingController genreController = TextEditingController();
  final c = context.appColors;

  await showModalBottomSheet(
    isScrollControlled: true,
    context: context,
    backgroundColor: c.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return StatefulBuilder(
        builder: (sheetContext, setModalState) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
            ),
            child: SafeArea(
              child: SizedBox(
                height: MediaQuery.of(sheetContext).size.height * 0.6,
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: c.outlineVariant,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Select Genre',
                          style: Theme.of(sheetContext).textTheme.titleLarge,
                        ),
                      ),
                    ),
                    const Divider(),
                    Expanded(
                      child: ListView.separated(
                        separatorBuilder: (_, __) => const Divider(),
                        itemCount: booksGenres.length + 1,
                        itemBuilder: (context, index) {
                          if (index == booksGenres.length) {
                            return ListTile(
                              leading: Icon(Icons.add_rounded, color: c.primary),
                              title: Text(
                                'Add New Genre',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(color: c.primary),
                              ),
                              onTap: () {
                                setModalState(() {
                                  showTextField = true;
                                });
                              },
                            );
                          }
                          return ListTile(
                            title: Text(
                              booksGenres[index],
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            onTap: () {
                              Navigator.pop(sheetContext);
                              onSelected(booksGenres[index]);
                            },
                          );
                        },
                      ),
                    ),
                    if (showTextField)
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: genreController,
                                decoration: InputDecoration(
                                  labelText: 'Enter New Genre',
                                  filled: true,
                                  fillColor: c.surfaceContainerLowest,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: () {
                                final entered = genreController.text.trim();
                                if (entered.isNotEmpty) {
                                  booksGenres.add(entered);
                                  Navigator.pop(sheetContext);
                                  onSelected(entered);
                                }
                              },
                              child: const Text('Save'),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

// book filter sections of list of books
Future<void> fliterBookByGenre(BuildContext context, WidgetRef ref) async {
  String? selectedLanguage = ref.read(bookFilterLanguageProvider);
  String? selectedGenre = ref.read(bookFilterGenreProvider);
  final c = context.appColors;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: c.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return StatefulBuilder(builder: (sheetContext, setState) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: c.outlineVariant,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text('Filter Books',
                    style: Theme.of(sheetContext).textTheme.headlineSmall),
                const SizedBox(height: 20),
                DropdownButtonFormField<String>(
                  initialValue: selectedLanguage,
                  dropdownColor: c.surfaceContainer,
                  items: bookLanguage
                      .map((lang) =>
                          DropdownMenuItem(value: lang, child: Text(lang)))
                      .toList(),
                  decoration: InputDecoration(
                    labelText: 'Language',
                    filled: true,
                    fillColor: c.surfaceContainerLowest,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: c.outlineVariant),
                    ),
                  ),
                  onChanged: (value) =>
                      setState(() => selectedLanguage = value),
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: selectedGenre,
                  dropdownColor: c.surfaceContainer,
                  items: booksGenres
                      .map((gen) =>
                          DropdownMenuItem(value: gen, child: Text(gen)))
                      .toList(),
                  decoration: InputDecoration(
                    labelText: 'Genre',
                    filled: true,
                    fillColor: c.surfaceContainerLowest,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: c.outlineVariant),
                    ),
                  ),
                  onChanged: (value) => setState(() => selectedGenre = value),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            selectedLanguage = null;
                            selectedGenre = null;
                          });
                        },
                        child: const Text('Clear'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          ref.read(bookFilterLanguageProvider.notifier).state =
                              selectedLanguage;
                          ref.read(bookFilterGenreProvider.notifier).state =
                              selectedGenre;
                          Navigator.pop(sheetContext);
                        },
                        child: const Text('Apply Filter'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      });
    },
  );
}
