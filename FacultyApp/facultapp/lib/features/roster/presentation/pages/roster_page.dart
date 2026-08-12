import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class RosterPage extends StatefulWidget {
  const RosterPage({super.key});

  @override
  State<RosterPage> createState() => _RosterPageState();
}

class _RosterPageState extends State<RosterPage> {
  // Student roster data
  final List<_Student> _students = [
    _Student(name: 'Aarav Sharma', roll: '018', initials: 'AS', avatarBg: AppColors.avatarPinkBg, avatarText: AppColors.avatarPinkText, isPresent: true),
    _Student(name: 'Diya Krishnan', roll: '019', initials: 'DK', avatarBg: AppColors.avatarGreenBg, avatarText: AppColors.avatarGreenText, isPresent: true),
    _Student(name: 'Ishaan Verma', roll: '020', initials: 'IV', avatarBg: AppColors.avatarYellowBg, avatarText: AppColors.avatarYellowText, isPresent: false),
    _Student(name: 'Sara Thomas', roll: '021', initials: 'ST', avatarBg: AppColors.avatarBlueBg, avatarText: AppColors.avatarBlueText, isPresent: true),
    _Student(name: 'Mohammed Anas', roll: '022', initials: 'MA', avatarBg: AppColors.avatarPurpleBg, avatarText: AppColors.avatarPurpleText, isPresent: true),
    _Student(name: 'Riya Gupta', roll: '023', initials: 'RG', avatarBg: AppColors.avatarGreenBg, avatarText: AppColors.avatarGreenText, isPresent: true),
    _Student(name: 'Karan Joshi', roll: '024', initials: 'KJ', avatarBg: AppColors.avatarBlueBg, avatarText: AppColors.avatarBlueText, isPresent: false),
    _Student(name: 'Tanvi Shah', roll: '025', initials: 'TS', avatarBg: AppColors.avatarPinkBg, avatarText: AppColors.avatarPinkText, isPresent: true),
  ];

  int get _presentCount => _students.where((s) => s.isPresent == true).length;

  void _markAllPresent() {
    setState(() {
      for (var student in _students) {
        student.isPresent = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top Header section
            Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 16.0, bottom: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Mark Attendance',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Venture Design Studio',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                      // Grid icon button on top right
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.border, width: 1),
                        ),
                        child: const Icon(
                          Icons.grid_view_rounded,
                          color: AppColors.primaryNavy,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Today & Roster count chips
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.blueLight,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.calendar_today_rounded, color: AppColors.blue, size: 13),
                            SizedBox(width: 6),
                            Text(
                              'Today - 11:00 AM',
                              style: TextStyle(
                                color: AppColors.blue,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.goldLight,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.people_outline_rounded, color: AppColors.gold, size: 13),
                            const SizedBox(width: 6),
                            Text(
                              '$_presentCount/${_students.length} present',
                              style: const TextStyle(
                                color: AppColors.goldText,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Actions row: Mark all present & Sort
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _markAllPresent,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.blue,
                            side: const BorderSide(color: AppColors.blueBorder, width: 1.2),
                            minimumSize: const Size.fromHeight(40),
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          child: const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.done_all_rounded, size: 16),
                                SizedBox(width: 4),
                                Text('Mark all present', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.textSecondary,
                            side: const BorderSide(color: AppColors.border, width: 1.2),
                            minimumSize: const Size.fromHeight(40),
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          child: const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.swap_vert_rounded, size: 16),
                                SizedBox(width: 4),
                                Text('Sort', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Students List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 8.0, bottom: 180.0), // Space for submit button + nav bar
                itemCount: _students.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final student = _students[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border, width: 1.2),
                    ),
                    child: Row(
                      children: [
                        // Colorful Avatar
                        Container(
                          width: 44,
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: student.avatarBg,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            student.initials,
                            style: TextStyle(
                              color: student.avatarText,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),

                        // Name & Roll details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                student.name,
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Roll - ${student.roll}',
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Check & Cross Action buttons
                        Row(
                          children: [
                            // Present Button (Check icon)
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  student.isPresent = true;
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: student.isPresent == true ? AppColors.green : AppColors.greenLight,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: student.isPresent == true ? AppColors.green : AppColors.greenBorder,
                                    width: 1.2,
                                  ),
                                ),
                                child: Icon(
                                  Icons.check_rounded,
                                  color: student.isPresent == true ? Colors.white : AppColors.green,
                                  size: 18,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),

                            // Absent Button (Cross icon)
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  student.isPresent = false;
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: student.isPresent == false ? AppColors.red : AppColors.redLight,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: student.isPresent == false ? AppColors.red : AppColors.redBorder,
                                    width: 1.2,
                                  ),
                                ),
                                child: Icon(
                                  Icons.close_rounded,
                                  color: student.isPresent == false ? Colors.white : AppColors.red,
                                  size: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // Submit attendance floating gold button
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 84.0), // Above the floating bottom nav bar
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.gold,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            minimumSize: const Size.fromHeight(56),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Submit attendance • $_presentCount/${_students.length}',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _Student {
  final String name;
  final String roll;
  final String initials;
  final Color avatarBg;
  final Color avatarText;
  bool? isPresent; // true for present, false for absent, null for unselected

  _Student({
    required this.name,
    required this.roll,
    required this.initials,
    required this.avatarBg,
    required this.avatarText,
    this.isPresent,
  });
}
