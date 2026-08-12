import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class TimetablePage extends StatefulWidget {
  const TimetablePage({super.key});

  @override
  State<TimetablePage> createState() => _TimetablePageState();
}

class _TimetablePageState extends State<TimetablePage> {
  late final List<DateTime> _weekDates;
  late int _selectedDayIndex;

  final List<String> _weekDayNames = const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  void initState() {
    super.initState();
    // Calculate dates dynamically
    final now = DateTime.now();
    // Find the Monday of the current week
    final monday = now.subtract(Duration(days: now.weekday - 1));
    
    // Generate 14 days (current week + next week) to enable horizontal scrolling
    _weekDates = List.generate(14, (index) => monday.add(Duration(days: index)));
    
    // Default select today's date, or Monday (index 0) if not found
    final todayIndex = _weekDates.indexWhere((date) =>
        date.year == now.year && date.month == now.month && date.day == now.day);
    _selectedDayIndex = todayIndex != -1 ? todayIndex : 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            top: 16.0,
            bottom: 120.0, // Space for custom floating bottom navigation
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Title & Calendar button (padded horizontally)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'My Schedule',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.5,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Venture Design - Faculty',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border, width: 1),
                      ),
                      child: const Icon(
                        Icons.calendar_month_outlined,
                        color: AppColors.primaryNavy,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Days of the Week Selection Row (Horizontally Scrollable edge-to-edge)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  children: List.generate(_weekDates.length, (index) {
                    final date = _weekDates[index];
                    final isSelected = index == _selectedDayIndex;
                    final dayName = _weekDayNames[date.weekday - 1];
                    final dayNumber = date.day.toString();

                    return Padding(
                      padding: const EdgeInsets.only(right: 12.0),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedDayIndex = index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primaryNavy : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected ? AppColors.primaryNavy : AppColors.border,
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                dayName,
                                style: TextStyle(
                                  color: isSelected ? Colors.white.withValues(alpha: 0.8) : AppColors.textSecondary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                dayNumber,
                                style: TextStyle(
                                  color: isSelected ? Colors.white : AppColors.textPrimary,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 24),

              // Timetable Entries List (padded horizontally)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    _buildScheduleCard(
                      time: '09:00 - 11:00',
                      title: 'Venture Design - Sem 3',
                      location: 'Innovation Lab',
                      studentCount: '28',
                      stripeColor: AppColors.gold,
                    ),
                    const SizedBox(height: 16),
                    _buildScheduleCard(
                      time: '11:00 - 13:00',
                      title: 'Venture Design Studio',
                      location: 'Innovation Lab',
                      studentCount: '24',
                      stripeColor: AppColors.blue,
                      isNow: true,
                    ),
                    const SizedBox(height: 16),
                    
                    // Office Hours row (between Card 2 and Card 3)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                      child: Row(
                        children: [
                          Text(
                            '13:00',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 32),
                          Text(
                            'Office Hours',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    _buildScheduleCard(
                      time: '14:00 - 16:00',
                      title: 'Entrepreneurship - Sem 5',
                      location: 'Block C - 301',
                      studentCount: '32',
                      stripeColor: AppColors.green,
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

  Widget _buildScheduleCard({
    required String time,
    required String title,
    required String location,
    required String studentCount,
    required Color stripeColor,
    bool isNow = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 15,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22), // Account for outer container border width
        child: Stack(
          children: [
            // Left colored stripe
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 5,
              child: Container(color: stripeColor),
            ),
            // Main card content
            Padding(
              padding: const EdgeInsets.only(left: 24.0, top: 20.0, right: 20.0, bottom: 20.0), // Padding left accounts for stripe
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Time
                      Text(
                        time,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // Optional "Now" tag
                      if (isNow)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.goldLight,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.goldBorder, width: 1),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(color: AppColors.gold, shape: BoxShape.circle),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                'Now',
                                style: TextStyle(
                                  color: AppColors.goldText,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Title
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Metadata row (Location & Student count)
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, color: AppColors.textSecondary, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        location,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                      ),
                      const SizedBox(width: 18),
                      const Icon(Icons.people_outline_rounded, color: AppColors.textSecondary, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        studentCount,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Take attendance action button
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blueLight,
                      foregroundColor: AppColors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      minimumSize: const Size.fromHeight(48),
                      elevation: 0,
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.assignment_turned_in_outlined, size: 18),
                        SizedBox(width: 8),
                        Text(
                          'Take attendance',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
