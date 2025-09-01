import 'package:flutter/foundation.dart';
import '../../../data/repositories/book_repository.dart';
import '../../../domain/models/book.dart';

class BooksViewModel extends ChangeNotifier {
  final BookRepository repository;
  BooksViewModel(this.repository);

  List<Book> books = [];
  bool loading = false;
  Object? error;

  Future<void> load() async {
    try {
      loading = true;
      notifyListeners();
      books = await repository.getBooks();
    } catch (e) {
      error = e;
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
