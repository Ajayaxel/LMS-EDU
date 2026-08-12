import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/parent_header.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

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
            bottom: 140.0, // Clean spacing above bottom nav bar
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ParentHeader(title: 'Alerts'),
              const SizedBox(height: 16), // Tighter spacing below header

              // TODAY SECTION
              const Text(
                'TODAY',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),

              // TODAY Unified Card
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
                    _buildAlertItem(
                      title: 'Absence recorded',
                      subtitle: 'Aarav was absent for the full day • Jun 13',
                      timeOffset: '3h',
                      icon: Icons.close_rounded,
                      iconColor: AppColors.red,
                      iconBgColor: AppColors.redLight,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F4F8)),
                    ),
                    _buildAlertItem(
                      title: 'Fee due in 4 days',
                      subtitle: 'Sem 3 Instalment 2 • ₹62,500',
                      timeOffset: '6h',
                      icon: Icons.account_balance_wallet_outlined,
                      iconColor: AppColors.gold,
                      iconBgColor: AppColors.goldLight,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // THIS WEEK SECTION
              const Text(
                'THIS WEEK',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),

              // THIS WEEK Unified Card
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
                    _buildAlertItem(
                      title: 'Parent-Teacher Meeting',
                      subtitle: 'Sat, Jun 28 • 10:00 AM - Block A',
                      timeOffset: '2d',
                      icon: Icons.people_outline_rounded,
                      iconColor: AppColors.infoBlue,
                      iconBgColor: AppColors.infoBlueLight,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F4F8)),
                    ),
                    _buildAlertItem(
                      title: 'Result published',
                      subtitle: 'Mid-semester results are now available',
                      timeOffset: '3d',
                      icon: Icons.workspace_premium_outlined,
                      iconColor: AppColors.green,
                      iconBgColor: AppColors.greenLight,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F4F8)),
                    ),
                    _buildAlertItem(
                      title: 'Annual Day invite',
                      subtitle: 'Families invited - RSVP by Jul 01',
                      timeOffset: '4d',
                      icon: Icons.campaign_outlined,
                      iconColor: AppColors.infoBlue,
                      iconBgColor: AppColors.infoBlueLight,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Request a meeting button
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primaryNavy,
                  side: const BorderSide(color: Color(0xFFE6EEF5), width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  minimumSize: const Size.fromHeight(52),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.people_outline_rounded, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Request a meeting',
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
      ),
    );
  }

  Widget _buildAlertItem({
    required String title,
    required String subtitle,
    required String timeOffset,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Alert Icon Badge (Soft rounded square)
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          // Alert text column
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
          const SizedBox(width: 8),
          // Time offset text
          Text(
            timeOffset,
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
}
