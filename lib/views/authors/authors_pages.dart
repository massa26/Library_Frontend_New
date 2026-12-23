import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../mock_data/library_mock_data.dart';
import '../../models/book.dart';
import '../../widgets/book_image.dart';
import '../../widgets/custom_app_bar.dart';

class AuthorsPage extends StatefulWidget {
  const AuthorsPage({super.key});
  @override State<AuthorsPage> createState() => _AuthorsPageState();
}

class _AuthorsPageState extends State<AuthorsPage> {
  static const _authors = [
    ('James Clear', 'Self-development', 'A writer focused on habits and personal growth.'),
    ('Morgan Housel', 'Journalist', 'Explores the psychology of money and decisions.'),
    ('Paulo Coelho', 'Novelist', 'Brazilian lyricist and novelist.'),
    ('Dan Brown', 'Novelist', 'Known for mystery and thriller novels.'),
    ('Emily Rose', 'Poet', 'Contemporary writer and poet.'),
    ('David Miller', 'Playwright', 'Writer of contemporary stories.'),
  ];
  static const _tabs = ['All', 'Poets', 'Playwrights', 'Novelists', 'Journalists'];
  final _search = TextEditingController();
  int _selected = 0;
  @override void dispose() { _search.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final category = _selected == 0 ? '' : _tabs[_selected].substring(0, _tabs[_selected].length - 1).toLowerCase();
    final query = _search.text.trim().toLowerCase();
    final filtered = _authors.where((author) =>
      (category.isEmpty || author.$2.toLowerCase().contains(category)) &&
      (query.isEmpty || author.$1.toLowerCase().contains(query) || author.$3.toLowerCase().contains(query))).toList();
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(title: 'Authors'),
      body: ListView(padding: const EdgeInsets.fromLTRB(18, 8, 18, 24), children: [
        TextField(controller: _search, onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(hintText: 'Search authors', prefixIcon: Icon(Icons.search))),
        const SizedBox(height: 14),
        SizedBox(height: 38, child: ListView.separated(
          scrollDirection: Axis.horizontal, itemCount: _tabs.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) => ChoiceChip(label: Text(_tabs[i]), selected: _selected == i,
            onSelected: (_) => setState(() => _selected = i),
            selectedColor: AppColors.primary, backgroundColor: AppColors.grey50,
            labelStyle: TextStyle(color: _selected == i ? Colors.white : AppColors.grey700, fontSize: 12)),
        )),
        const SizedBox(height: 16),
        if (filtered.isEmpty)
          const Padding(padding: EdgeInsets.only(top: 50), child: Center(child: Text('No authors found.')))
        else ...filtered.map((author) => ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: 5),
          leading: const CircleAvatar(radius: 28, backgroundColor: AppColors.primaryLight,
            child: Icon(Icons.person_outline, color: AppColors.primary, size: 28)),
          title: Text(author.$1, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.grey900)),
          subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Text(author.$3, maxLines: 2, overflow: TextOverflow.ellipsis)),
          trailing: const Icon(Icons.chevron_right, color: AppColors.grey500),
          onTap: () => Get.toNamed(AppRoutes.authorDetails, arguments: author.$1),
        )),
      ]),
    );
  }
}

class AuthorDetailsPage extends StatelessWidget {
  const AuthorDetailsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final name = Get.arguments is String ? Get.arguments as String : 'James Clear';
    final books = LibraryMockData.searchable.where((b) => b.author == name).toList();
    final displayBooks = books.isEmpty ? LibraryMockData.searchable.take(4).toList() : books;
    return Scaffold(backgroundColor: AppColors.white, appBar: const CustomAppBar(title: 'Author Details'),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Center(child: Column(children: [
          const CircleAvatar(radius: 52, backgroundColor: AppColors.primaryLight,
            child: Icon(Icons.person_outline, size: 56, color: AppColors.primary)),
          const SizedBox(height: 12),
          Text(name, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 5),
          const Text('Writer & Author', style: TextStyle(color: AppColors.grey500)),
          const SizedBox(height: 10),
          const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.star, color: AppColors.yellow, size: 18), SizedBox(width: 4),
            Text('4.8', style: TextStyle(fontWeight: FontWeight.w700)),
          ]),
        ])),
        const SizedBox(height: 24),
        Text('About', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('$name is an author whose work inspires readers and encourages them to explore new ideas. Discover a selection of books below.',
          style: const TextStyle(color: AppColors.grey600, height: 1.6)),
        const SizedBox(height: 22),
        Text('Products', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          itemCount: displayBooks.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 12, childAspectRatio: .62),
          itemBuilder: (_, i) => _BookTile(book: displayBooks[i])),
      ]),
    );
  }
}

class _BookTile extends StatelessWidget {
  const _BookTile({required this.book});
  final Book book;
  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(12),
    onTap: () => Get.toNamed(AppRoutes.bookDetails, arguments: book),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(10),
        child: SizedBox(width: double.infinity, child: BookImage(url: book.imageUrl, fallback: const Icon(Icons.menu_book, color: AppColors.grey400))))),
      const SizedBox(height: 7),
      Text(book.title, maxLines: 1, overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.grey900)),
      Text(book.author ?? 'Unknown author', maxLines: 1, overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 11, color: AppColors.grey500)),
    ]),
  );
}

