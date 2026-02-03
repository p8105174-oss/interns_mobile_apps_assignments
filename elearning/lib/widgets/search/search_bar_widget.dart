import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final String hint;

  const SearchBarWidget({super.key, required this.hint});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        decoration: InputDecoration(
          icon: const Icon(Icons.search),
          hintText: hint,
          border: InputBorder.none,
          suffixIcon: const Icon(Icons.tune),
        ),
      ),
    );
  }
}
