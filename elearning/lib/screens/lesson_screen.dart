import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../models/course/course_model.dart';
import '../models/course/lesson_model.dart';
import '../services/course_service.dart';
import '../widgets/course/youtube_player_widget.dart';
import '../widgets/course/course_detail.dart';
import '../widgets/course/lesson_tabs.dart';
import '../widgets/course/lesson_tile.dart';
import '../widgets/course/bottom_action_button.dart';

class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  final LessonService _service = LessonService();

  late Future<Course> _courseFuture;
  YoutubePlayerController? _controller;
  Lesson? _currentLesson;

  @override
  void initState() {
    super.initState();
    _courseFuture = _service.loadCourse();
  }

  @override
  void dispose() {
    _controller?.close();
    super.dispose();
  }

  void _playLesson(Lesson lesson) {
    final videoId = YoutubePlayerController.convertUrlToId(lesson.youtubeUrl);

    if (videoId == null || videoId.isEmpty) return;

    setState(() {
      _currentLesson = lesson;
    });

    _controller?.loadVideoById(videoId: videoId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lesson')),
      body: FutureBuilder<Course>(
        future: _courseFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final course = snapshot.data!;
          _currentLesson ??= course.lessons.firstWhere(
            (l) => l.id == course.currentLessonId,
          );

          _controller ??=
              YoutubePlayerController(
                params: const YoutubePlayerParams(showFullscreenButton: true),
              )..loadVideoById(
                videoId: YoutubePlayerController.convertUrlToId(
                  _currentLesson!.youtubeUrl,
                )!,
              );

          final nextLesson = course.lessons
              .where((l) => l.status == 'next')
              .cast<Lesson?>()
              .firstOrNull;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                YoutubePlayerWidget(controller: _controller!),
                CourseDetail(lesson: _currentLesson!),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: LessonTabs(),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: course.lessons.map((lesson) {
                      return LessonTile(
                        lesson: lesson,
                        isActive: lesson.id == _currentLesson!.id,
                        onTap: () => _playLesson(lesson),
                      );
                    }).toList(),
                  ),
                ),

                BottomActionButton(
                  label: 'Next Lesson →',
                  onPressed: nextLesson == null
                      ? () {}
                      : () => _playLesson(nextLesson),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
