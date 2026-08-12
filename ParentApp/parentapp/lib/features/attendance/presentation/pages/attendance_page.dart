import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/parent_header.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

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
              const ParentHeader(title: 'Attendance'),
              const SizedBox(height: 24),

              // Summary Card (Circular progress indicator)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      // Circular indicator stack
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 76,
                            height: 76,
                            child: CircularProgressIndicator(
                              value: 0.92,
                              strokeWidth: 8,
                              backgroundColor: AppColors.greenLight,
                              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.green),
                            ),
                          ),
                          const Text(
                            '92%',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 20),
                      // Text explanation
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Above requirement Badge
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.greenLight,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: AppColors.greenBorder, width: 1),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.check_rounded, color: AppColors.green, size: 14),
                                  SizedBox(width: 4),
                                  Text(
                                    'Above requirement',
                                    style: TextStyle(
                                      color: AppColors.green,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              '184 of 200 sessions attended this semester.',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Calendar Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'August 2026',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Days of Week Header
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _DayOfWeekLabel('M'),
                          _DayOfWeekLabel('T'),
                          _DayOfWeekLabel('W'),
                          _DayOfWeekLabel('T'),
                          _DayOfWeekLabel('F'),
                          _DayOfWeekLabel('S'),
                          _DayOfWeekLabel('S'),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Calendar Grid (Simulated for mockup consistency)
                      _buildCalendarGrid(),
                      const SizedBox(height: 20),

                      // Legends
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildLegendDot(AppColors.green, 'Present'),
                          const SizedBox(width: 24),
                          _buildLegendDot(AppColors.gold, 'Late'),
                          const SizedBox(width: 24),
                          _buildLegendDot(AppColors.red, 'Absent'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // Recent Absences Section Title
              const Text(
                'Recent absences',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Recent Absences Unified Card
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
                    _buildAbsenceItem(
                      title: 'Full day absent',
                      subtitle: 'No leave applied',
                      date: 'Jun 13',
                      icon: Icons.close_rounded,
                      iconColor: AppColors.red,
                      bgColor: AppColors.redLight,
                      borderColor: AppColors.redBorder,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F4F8)),
                    ),
                    _buildAbsenceItem(
                      title: 'Late arrival',
                      subtitle: 'Statistics • 15 min',
                      date: 'Jun 10',
                      icon: Icons.access_time_rounded,
                      iconColor: AppColors.gold,
                      bgColor: AppColors.goldLight,
                      borderColor: AppColors.goldBorder,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F4F8)),
                    ),
                    _buildAbsenceItem(
                      title: 'Full day absent',
                      subtitle: 'Medical leave',
                      date: 'Jun 04',
                      icon: Icons.close_rounded,
                      iconColor: AppColors.red,
                      bgColor: AppColors.redLight,
                      borderColor: AppColors.redBorder,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAbsenceItem({
    required String title,
    required String subtitle,
    required String date,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required Color borderColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
      child: Row(
        children: [
          // Soft rounded square icon badge
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: borderColor.withValues(alpha: 0.5), width: 1),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          // Absence details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          // Date
          Text(
            date,
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Helper to build a simplified mock calendar grid
  Widget _buildCalendarGrid() {
    // 1 for Present, 2 for Late, 3 for Absent, 0 for empty/inactive
    final List<List<int>> calendarData = [
      [0, 0, 0, 0, 0, 0, 0], // Previous month empty days (represented by inactive)
      [1, 1, 1, 1, 1, 1, 0],
      [1, 1, 1, 2, 1, 1, 0],
      [1, 1, 2, 1, 1, 3, 0],
      [1, 1, 1, 1, 1, 0, 0],
    ];

    return Column(
      children: calendarData.map((row) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: row.map((dayStatus) {
              Color cellColor = Colors.transparent;
              if (dayStatus == 1) cellColor = AppColors.green;
              if (dayStatus == 2) cellColor = AppColors.gold;
              if (dayStatus == 3) cellColor = AppColors.red;
              if (dayStatus == 0) cellColor = Colors.grey.shade100;

              return Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: cellColor,
                  borderRadius: BorderRadius.circular(6),
                  border: dayStatus == 0 
                    ? Border.all(color: Colors.grey.shade200, width: 1)
                    : null,
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLegendDot(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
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

class _DayOfWeekLabel extends StatelessWidget {
  final String label;
  const _DayOfWeekLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
