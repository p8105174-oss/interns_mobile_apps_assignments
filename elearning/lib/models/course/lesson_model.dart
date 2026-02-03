class Lesson {
  final int id;
  final String title;
  final String module;
  final String duration;
  final String status;
  final String youtubeUrl;

  Lesson({
    required this.id,
    required this.title,
    required this.module,
    required this.duration,
    required this.status,
    required this.youtubeUrl,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'],
      title: json['title'],
      module: json['module'],
      duration: json['duration'],
      status: json['status'],
      youtubeUrl: json['youtubeUrl'],
    );
  }
}
