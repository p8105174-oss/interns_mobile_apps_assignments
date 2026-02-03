import 'package:flutter/material.dart';

class LessonTabs extends StatelessWidget {
  const LessonTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Text(
          'Lessons',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
        ),
        SizedBox(width: 24),
        Text('Resources'),
      ],
    );
  }
}
