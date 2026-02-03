import 'package:go_router/go_router.dart';
import '../screens/search_course_screen.dart';
import '../screens/lesson_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/search-courses',
  routes: [
    GoRoute(
      path: '/search-courses',
      builder: (context, state) => const SearchCoursesScreen(),
    ),
    GoRoute(path: '/lesson', builder: (context, state) => const LessonScreen()),
  ],
);
