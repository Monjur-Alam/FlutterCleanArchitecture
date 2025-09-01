class ApiBook {
  final String id;
  final String title;
  final String author;

  ApiBook({required this.id, required this.title, required this.author});

  factory ApiBook.fromJson(Map<String, dynamic> json) => ApiBook(
        id: json['id'] as String,
        title: json['title'] as String,
        author: json['author'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'author': author,
      };
}
