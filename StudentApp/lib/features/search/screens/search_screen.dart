import 'package:flutter/material.dart';
import 'package:studentapp/const/app_themes.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Search",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 16),
          // Search input field
          TextField(
            decoration: InputDecoration(
              hintText: "Search courses, topics, mentors...",
              prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textLight),
              fillColor: const Color(0xFFF3F4F6),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "Popular Categories",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),
          // Wrap categories
          Wrap(
            spacing: 8,
            runSpacing: 10,
            children: [
              _buildCategoryChip("Financial Management"),
              _buildCategoryChip("Business Analytics"),
              _buildCategoryChip("Tax Planning"),
              _buildCategoryChip("Corporate Finance"),
              _buildCategoryChip("Investment Banking"),
              _buildCategoryChip("Audit & Assurance"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEBF1F6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFD4E2ED)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
