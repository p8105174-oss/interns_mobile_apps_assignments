import 'package:flutter/material.dart';

class FilterChipsWidget extends StatelessWidget {
  final List<String> filters;

  const FilterChipsWidget({super.key, required this.filters});

  @override
  Widget build(BuildContext context) {
    if (filters.isEmpty) {
      return const SizedBox.shrink();
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: filters.map((filter) {
        return Chip(label: Text(filter));
      }).toList(),
    );
  }
}
