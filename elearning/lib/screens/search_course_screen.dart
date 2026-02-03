import 'package:flutter/material.dart';

import '../services/search_service.dart';
import '../models/search/search_data_model.dart';
import 'lesson_screen.dart';

import '../widgets/search/search_bar_widget.dart';
import '../widgets/search/filter_chips_widget.dart';
import '../widgets/search/featured_course_card.dart';
import '../widgets/search/search_course_tile.dart';
import '../widgets/search/search_bottom_nav.dart';

class SearchCoursesScreen extends StatelessWidget {
  const SearchCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Search Courses'),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: FutureBuilder<SearchData>(
        future: SearchService().loadSearchData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData) {
            return const Center(child: Text('No data found'));
          }

          final data = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListView(
              children: [
                SearchBarWidget(hint: data.queryHint),
                const SizedBox(height: 16),

                FilterChipsWidget(filters: data.filters),
                const SizedBox(height: 16),

                Text(
                  '${data.resultsCount} results found',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),

                FeaturedCourseCard(course: data.featuredCourse),
                const SizedBox(height: 16),

                ...data.courses.map(
                  (course) => SearchCourseTile(
                    course: course,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LessonScreen()),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: const SearchBottomNav(),
    );
  }
}
