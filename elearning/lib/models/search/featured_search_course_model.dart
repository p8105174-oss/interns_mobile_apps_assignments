class FeaturedSearchCourse {
  final String image;
  final String title;
  final String author;
  final String authorRole;

  FeaturedSearchCourse({
    required this.image,
    required this.title,
    required this.author,
    required this.authorRole,
  });

  factory FeaturedSearchCourse.fromJson(Map<String, dynamic> json) {
    return FeaturedSearchCourse(
      image: json['image'],
      title: json['title'],
      author: json['author'],
      authorRole: json['authorRole'],
    );
  }
}
