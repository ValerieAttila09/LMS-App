class Book {
  final String id;
  final String title;
  final String subtitle;
  final String authors;
  final String image;
  final String url;

  const Book({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.authors,
    required this.image,
    required this.url,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      authors: json['authors'] as String,
      image: json['image'] as String,
      url: json['url'] as String,
    );
  }
}
