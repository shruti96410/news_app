class News {
  String title;
  String description;
  String image;
  String content;

  News({
    required this.title,
    required this.description,
    required this.image,
    required this.content,
  });

  factory News.fromJson(Map json) {
    return News(
      title: json['title'] ?? "",
      description: json['description'] ?? "",
      image: json['urlToImage'] ?? "",
      content: json['content'] ?? "",
    );
  }
}