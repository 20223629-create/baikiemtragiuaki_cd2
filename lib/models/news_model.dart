class Article {
  final int id;
  final String title;
  final String body;
  final String imageUrl;

  Article({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      imageUrl: "https://picsum.photos/id/${json['id'] + 20}/600/400",
    );
  }
}