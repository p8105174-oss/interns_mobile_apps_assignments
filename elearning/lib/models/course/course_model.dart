import 'lesson_model.dart';

class Course {
  final int currentLessonId;
  final List<Lesson> lessons;

  Course({required this.currentLessonId, required this.lessons});

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      currentLessonId: json['currentLessonId'],
      lessons: (json['lessons'] as List)
          .map((e) => Lesson.fromJson(e))
          .toList(),
    );
  }
}
