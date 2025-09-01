import '../../domain/models/book.dart';
import '../services/book_api_service.dart';

class BookRepository {
  final BookApiService api;
  BookRepository({required this.api});

  Future<List<Book>> getBooks() async {
    final apiBooks = await api.fetchBooks();
    return apiBooks
        .map((b) => Book(id: b.id, title: b.title, author: b.author))
        .toList();
  }
}
