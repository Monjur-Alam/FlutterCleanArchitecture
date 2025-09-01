import 'dart:async';
import '../model/api_book.dart';

class BookApiService {
  Future<List<ApiBook>> fetchBooks() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      ApiBook(id: '1', title: 'Flutter Clean Architecture', author: 'You'),
      ApiBook(id: '2', title: 'Dart Patterns', author: 'Coder'),
    ];
  }
}
