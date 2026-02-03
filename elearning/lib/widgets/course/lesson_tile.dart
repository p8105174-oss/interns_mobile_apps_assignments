import 'package:flutter/material.dart';
import '../../models/course/lesson_model.dart';

class LessonTile extends StatelessWidget {
  final Lesson lesson;
  final bool isActive;
  final VoidCallback? onTap;

  const LessonTile({
    super.key,
    required this.lesson,
    required this.isActive,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color color = Colors.grey;

    switch (lesson.status) {
      case 'completed':
        icon = Icons.check_circle;
        color = Colors.blue;
        break;
      case 'playing':
        icon = Icons.play_circle_fill;
        color = Colors.blue;
        break;
      case 'locked':
        icon = Icons.lock;
        break;
      default:
        icon = Icons.play_circle_outline;
    }

    return ListTile(
      enabled: lesson.status != 'locked',
      leading: Icon(icon, color: color),
      title: Text(
        lesson.title,
        style: TextStyle(
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: Text(lesson.duration),
      onTap: lesson.status == 'locked' ? null : onTap,
    );
  }
}
