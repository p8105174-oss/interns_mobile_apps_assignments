class SearchCourse {
  final String title;
  final String author;
  final String hours;
  final double price;
  final String image;
  final bool isFree;

  SearchCourse({
    required this.title,
    required this.author,
    required this.hours,
    required this.price,
    required this.image,
    required this.isFree,
  });

  factory SearchCourse.fromJson(Map<String, dynamic> json) {
    return SearchCourse(
      title: json['title'],
      author: json['author'],
      hours: json['hours'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      isFree: json['isFree'],
    );
  }

  String get priceText => isFree ? 'FREE' : '\$${price.toStringAsFixed(2)}';
}
