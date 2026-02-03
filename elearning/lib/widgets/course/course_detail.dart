import 'package:flutter/material.dart';
import '../../models/course/lesson_model.dart';

class CourseDetail extends StatelessWidget {
  final Lesson lesson;

  const CourseDetail({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lesson.title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(lesson.module, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 8),
          Text('Duration: ${lesson.duration}'),
        ],
      ),
    );
  }
}
