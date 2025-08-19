class Article {
  final String title;
  final String description;
  final String url;
  final String imageUrl;
  final String author;
  final String source;
  final String publishedAt;

  Article({
    required this.title,
    required this.description,
    required this.url,
    required this.imageUrl,
    required this.author,
    required this.source,
    required this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'No Title',
      description: json['description'] ?? 'No Description',
      url: json['url'] ?? '',
      imageUrl: json['urlToImage'] ?? '',
      author: json['author'] ?? 'Unknown',
      source: json['source']['name'] ?? 'Unknown',
      publishedAt: json['publishedAt'] != null
          ? json['publishedAt'].substring(0, 10)
          : '',
    );
  }
}
