class TipArticle {
  final int id;
  final String title;
  final String body;

  TipArticle({
    required this.id,
    required this.title,
    required this.body,
  });

  factory TipArticle.fromJson(Map<String, dynamic> json) {
    return TipArticle(
      id: json['id'] as int,
      title: (json['title'] as String).trim(),
      body: (json['body'] as String).replaceAll('\n', ' ').trim(),
    );
  }
}