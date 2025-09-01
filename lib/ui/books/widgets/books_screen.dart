import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/repositories/book_repository.dart';
import '../../../data/services/book_api_service.dart';
import '../../core/ui/app_button.dart';
import '../view_model/books_view_model.dart';

class BooksScreen extends StatelessWidget {
  const BooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BooksViewModel(BookRepository(api: BookApiService()))..load(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Books')),
        body: Consumer<BooksViewModel>(
          builder: (context, vm, _) {
            if (vm.loading) return const Center(child: CircularProgressIndicator());
            if (vm.error != null) {
              return Center(child: Text('Error: ${vm.error}'));
            }
            if (vm.books.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('No books'),
                    const SizedBox(height: 8),
                    AppButton(label: 'Reload', onPressed: () => vm.load()),
                  ],
                ),
              );
            }
            return ListView.separated(
              itemCount: vm.books.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final b = vm.books[i];
                return ListTile(
                  title: Text(b.title),
                  subtitle: Text(b.author),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
