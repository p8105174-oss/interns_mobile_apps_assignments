import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/course/course_model.dart';

class LessonService {
  Future<Course> loadCourse() async {
    final jsonString = await rootBundle.loadString('assets/data/course.json');
    final data = json.decode(jsonString);
    return Course.fromJson(data);
  }
}
