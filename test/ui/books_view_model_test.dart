import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_app/ui/books/view_model/books_view_model.dart';
import 'package:flutter_clean_app/data/repositories/book_repository.dart';
import 'package:flutter_clean_app/domain/models/book.dart';

class _FakeRepo extends BookRepository {
  _FakeRepo(): super(api: throw UnimplementedError());
  @override
  Future<List<Book>> getBooks() async => [const Book(id: '1', title: 'T', author: 'A')];
}

void main() {
  test('loads books', () async {
    final vm = BooksViewModel(_FakeRepo());
    await vm.load();
    expect(vm.books.length, 1);
  });
}
