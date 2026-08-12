import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/parent_header.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            left: 20.0,
            right: 20.0,
            top: 16.0,
            bottom: 120.0, // Space for custom bottom navigation
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ParentHeader(title: 'Progress'),
              const SizedBox(height: 24),

              // GPA Trend Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'GPA Trend',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Last 5 semesters',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 28),

                      // GPA Bar Chart
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _buildGpaBar('7.2', 0.65, 'S1', AppColors.gpaTrendGradient),
                          _buildGpaBar('7.8', 0.72, 'S2', AppColors.gpaTrendGradient),
                          _buildGpaBar('8.0', 0.76, 'S3', AppColors.gpaTrendGradient),
                          _buildGpaBar('8.1', 0.78, 'S4', AppColors.gpaTrendGradient),
                          _buildGpaBar('8.4', 0.84, 'S5', [AppColors.gold, AppColors.gold], isHighlighted: true),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // Subject Grades Section Title
              const Text(
                'Subject grades',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Subject Grades Unified Card
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFEBF2F7), width: 1.5),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.cardShadow,
                      blurRadius: 15,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildSubjectItem(
                      name: 'Financial Accounting',
                      progress: 0.80,
                      grade: 'A',
                      progressColor: AppColors.green,
                      badgeTextColor: AppColors.green,
                      badgeBgColor: AppColors.greenLight,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F4F8)),
                    ),
                    _buildSubjectItem(
                      name: 'Venture Design Studio',
                      progress: 0.92,
                      grade: 'A+',
                      progressColor: AppColors.green,
                      badgeTextColor: AppColors.green,
                      badgeBgColor: AppColors.greenLight,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F4F8)),
                    ),
                    _buildSubjectItem(
                      name: 'Business Statistics',
                      progress: 0.70,
                      grade: 'B+',
                      progressColor: AppColors.infoBlue,
                      badgeTextColor: AppColors.green,
                      badgeBgColor: AppColors.greenLight,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F4F8)),
                    ),
                    _buildSubjectItem(
                      name: 'Marketing Principles',
                      progress: 0.60,
                      grade: 'B',
                      progressColor: AppColors.gold,
                      badgeTextColor: AppColors.gold,
                      badgeBgColor: AppColors.goldLight,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Mentor Feedback Card
              _buildMentorCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubjectItem({
    required String name,
    required double progress,
    required String grade,
    required Color progressColor,
    required Color badgeTextColor,
    required Color badgeBgColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
      child: Row(
        children: [
          // Subject Name and Progress Bar
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(right: 24.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: const Color(0xFFF0F4F8),
                      valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Grade Badge
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: badgeBgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              grade,
              style: TextStyle(
                color: badgeTextColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMentorCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF8EC), // Light gold/cream background
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFF5E3C3), // Subtle gold border
          width: 1.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Lavender Avatar with "MK" initials
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: Color(0xFFE2DCF7), // Light purple/lavender background
              shape: BoxShape.circle,
            ),
            child: const Text(
              'MK',
              style: TextStyle(
                color: Color(0xFF6356B2), // Deep purple text
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Mentor Details & Message
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dr. Mani Karthik • Mentor',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '"Aarav shows strong entrepreneurial instincts. Encourage him to lead the next venture sprint."',
                  style: TextStyle(
                    color: AppColors.textSecondary.withValues(alpha: 0.95),
                    fontSize: 14,
                    height: 1.4,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGpaBar(String value, double heightPercentage, String label, List<Color> gradientColors, {bool isHighlighted = false}) {
    const double chartMaxHeight = 120.0;
    final double barHeight = chartMaxHeight * heightPercentage;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          value,
          style: TextStyle(
            color: isHighlighted ? AppColors.gold : AppColors.infoBlue,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 32,
          height: barHeight,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
            gradient: LinearGradient(
              colors: gradientColors,
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
