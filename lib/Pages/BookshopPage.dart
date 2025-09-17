import 'package:flutter/material.dart';
import 'package:flutteranimationdemo/models/book.dart';
import 'package:flutteranimationdemo/Pages/BookDetailPage.dart';
import 'package:flutteranimationdemo/utils/radial_hero_animator.dart';

class BookshopPage extends StatefulWidget {
  const BookshopPage({super.key});

  @override
  State<BookshopPage> createState() => _BookshopPageState();
}

class _BookshopPageState extends State<BookshopPage> {
  List<Book> books = Book.getSampleBooks();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookshop'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: books.length,
        itemBuilder: (context, index) {
          return BookCard(book: books[index]);
        },
      ),
    );
  }
}

class BookCard extends StatelessWidget {
  final Book book;

  const BookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Get the position of the tapped book card for the animation center
        final RenderBox renderBox = context.findRenderObject() as RenderBox;
        final position = renderBox.localToGlobal(Offset.zero);
        final size = renderBox.size;
        final center = Offset(
          position.dx + size.width / 2,
          position.dy + size.height / 2,
        );

        final animator = const RadialHeroAnimator();
        Navigator.of(context).push(
          animator.buildRoute(
            page: BookDetailPage(book: book),
            center: center,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Hero(
              tag: 'book-cover-${book.id}',
              child: Image.network(
                book.imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(book.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(book.author, maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

