import 'search_course_model.dart';
import 'featured_search_course_model.dart';

class SearchData {
  final String queryHint;
  final int resultsCount;
  final List<String> filters;
  final FeaturedSearchCourse featuredCourse;
  final List<SearchCourse> courses;

  SearchData({
    required this.queryHint,
    required this.resultsCount,
    required this.filters,
    required this.featuredCourse,
    required this.courses,
  });

  factory SearchData.fromJson(Map<String, dynamic> json) {
    return SearchData(
      queryHint: json['queryHint'],
      resultsCount: json['resultsCount'],
      filters: List<String>.from(json['filters']),
      featuredCourse: FeaturedSearchCourse.fromJson(json['featuredCourse']),
      courses: (json['courses'] as List)
          .map((e) => SearchCourse.fromJson(e))
          .toList(),
    );
  }
}
