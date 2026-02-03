import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/search/search_data_model.dart';

class SearchService {
  Future<SearchData> loadSearchData() async {
    final jsonString = await rootBundle.loadString(
      'assets/data/search_courses.json',
    );
    final Map<String, dynamic> data = json.decode(jsonString);
    return SearchData.fromJson(data);
  }
}
