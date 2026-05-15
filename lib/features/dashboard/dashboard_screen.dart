import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pension_admin/constants/route_constants.dart';
import 'package:pension_admin/core/constants/app_colors.dart';
import 'package:pension_admin/features/dashboard/data/dashboard_controller.dart';
import 'package:pension_admin/features/dashboard/data/models/dashboard_model.dart';
import 'dashboard_bottom_nav.dart';
import 'package:timeago/timeago.dart' as timeago;

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTopBar(),
              const SizedBox(height: 24),
              _buildHeader(),
              const SizedBox(height: 20),
              _buildSearchBar(),
              const SizedBox(height: 16),
              _buildAddButton(),

              Consumer(
                builder: (context, ref, child) {
                  final dashboardAsync = ref.watch(dashboardControllerProvider);

                  return dashboardAsync.when(
                    data: (state) => Column(
                      children: [
                        const SizedBox(height: 32),
                        _buildSummaryCards(state.dashboardData),
                        const SizedBox(height: 32),
                        _buildRecentActivity(),
                        const SizedBox(height: 32),
                        _buildSystemHealth(),
                        const SizedBox(height: 32),
                      ],
                    ),
                    loading: () => const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32.0),
                        child: CircularProgressIndicator(
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ),
                    error: (err, stack) => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Text(
                          'Error: $err',
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: DashboardBottomNav(
        selectedIndex: _selectedIndex,
        onItemSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: const [
            Icon(Icons.account_balance, color: AppColors.primaryBlue, size: 24),
            SizedBox(width: 8),
            Text(
              'NRB Pension',
              style: TextStyle(
                color: AppColors.primaryBlue,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.orange.withValues(
              alpha: 0.2,
            ), // Light orange background for avatar
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.orange.withValues(alpha: 0.5),
              width: 1,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Administrative\nConsole',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            color: AppColors.primaryBlue,
            height: 1.1,
            letterSpacing: -0.5,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "Overseeing Nepal Rastra Bank's digital\npension records.",
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textGrey,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'SEARCH PENSIONER',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
            color: AppColors.primaryBlue,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: 'Enter Staff Code...',
            hintStyle: const TextStyle(
              color: AppColors.textLightGrey,
              fontSize: 14,
            ),
            prefixIcon: const Icon(
              Icons.search,
              color: AppColors.textLightGrey,
            ),
            filled: true,
            fillColor: const Color(0xFFEBECEF), // Light grey input box
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 0),
          ),
        ),
      ],
    );
  }

  Widget _buildAddButton() {
    return ElevatedButton.icon(
      onPressed: () {
        context.push(RoutePaths.addPensioner);
      },
      icon: const Icon(Icons.add, color: Colors.white, size: 18),
      label: const Text(
        'Add New Pensioner',
        style: TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryBlue,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
    );
  }

  Widget _buildSummaryCards(DashboardModel data) {
    return Column(
      children: [
        // Card 1: Total Enrolled
        _buildStatCard(
          title: 'TOTAL ENROLLED',
          value: data.totalEnrollments,
          valueColor: AppColors.primaryBlue,
          subtitleWidget: Row(
            children: [
              Icon(
                Icons.trending_up,
                color: double.parse(data.percentageChangeInEnrollments) >= 0.0
                    ? Colors.green
                    : Colors.red,
                size: 14,
              ),
              SizedBox(width: 4),
              Text(
                '${data.percentageChangeInEnrollments}% from last month',
                style: TextStyle(
                  color: double.parse(data.percentageChangeInEnrollments) >= 0.0
                      ? Colors.green
                      : Colors.red,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          bgColor: Colors.white,
          titleColor: AppColors.textGrey,
        ),
        const SizedBox(height: 16),
        // Card 2: Verified (Month)
        _buildStatCard(
          title: 'VERIFIED (MONTH)',
          value: data.totalVerifications,
          valueColor: Colors.white,
          subtitleWidget: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 4,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: 0.84,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Target: 1,000 renewals',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          bgColor: AppColors.primaryBlue,
          titleColor: Colors.white.withValues(alpha: 0.7),
        ),
        const SizedBox(height: 16),
        // Card 3: Pending Review
        _buildStatCard(
          title: 'PENDING REVIEW',
          value: '0',
          valueColor: Colors.black,
          subtitleWidget: Row(
            children: const [
              Icon(
                Icons.hourglass_empty,
                color: AppColors.primaryBlue,
                size: 14,
              ),
              SizedBox(width: 4),
              Text(
                'Requires immediate attention',
                style: TextStyle(
                  color: AppColors.primaryBlue,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          bgColor: Colors.white,
          titleColor: AppColors.textGrey,
        ),
        const SizedBox(height: 16),
        // Card 4: System Failures
        _buildStatCard(
          title: 'TOTAL FAILED VERIFICATION',
          value: data.totalFailedVerifications,
          valueColor: Colors.redAccent,
          subtitleWidget: Row(
            children: const [
              Icon(
                Icons.warning_amber_rounded,
                color: Colors.redAccent,
                size: 14,
              ),
              SizedBox(width: 4),
              Text(
                'Biometric mismatches',
                style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          bgColor: const Color(0xFFFDECEA), // Light pink
          titleColor: Colors.redAccent.withValues(alpha: 0.8),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required Color valueColor,
    required Widget subtitleWidget,
    required Color bgColor,
    required Color titleColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: bgColor == Colors.white
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w900,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 12),
          subtitleWidget,
        ],
      ),
    );
  }

  Widget _buildRecentActivity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Recent Activity',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AppColors.primaryBlue,
              ),
            ),
            Text(
              'View All Records',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryBlue,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Consumer(
          builder: (context, ref, child) {
            final dashboardAsync = ref.watch(dashboardControllerProvider);
            return dashboardAsync.when(
              data: (state) => Column(
                children: state.users.take(4).map((user) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: InkWell(
                      onTap: () {
                        context.push(
                          RoutePaths.pensionerProfile,
                          extra: user.pensionId,
                        );
                      },
                      child: _buildActivityItem(
                        icon: Icons.person_add_alt_1,
                        iconColor: AppColors.primaryBlue,
                        iconBgColor: AppColors.primaryBlue.withValues(
                          alpha: 0.1,
                        ),
                        title: user.name,
                        subtitle: 'Staff Code: #${user.pensionId} • Registered',
                        timeDesc: timeago.format(
                          DateTime.parse(user.createdAt),
                          allowFromNow: true,
                        ),
                        badgeText: user.isActive ? 'ACTIVE' : 'INACTIVE',
                        badgeColor: user.isActive ? Colors.green : Colors.red,
                        badgeBgColor: user.isActive
                            ? Colors.green.withValues(alpha: 0.15)
                            : Colors.red.withValues(alpha: 0.15),
                      ),
                    ),
                  );
                }).toList(),
              ),
              loading: () =>
                  const SizedBox.shrink(), // Already showing loading in main builder
              error: (err, stack) => const SizedBox.shrink(),
            );
          },
        ),
        // _buildActivityItem(
        //   icon: Icons.assignment_turned_in,
        //   iconColor: AppColors.primaryBlue,
        //   iconBgColor: AppColors.primaryBlue.withValues(alpha: 0.1),
        //   title: 'Shrestha, Madhav Raj',
        //   subtitle: 'Staff Code: #NRB-1921 • Verification Success',
        //   timeDesc: '2 mins ago',
        //   badgeText: 'COMPLETED',
        //   badgeColor: Colors.green,
        //   badgeBgColor: Colors.green.withValues(alpha: 0.15),
        // ),
        // const SizedBox(height: 12),
        // _buildActivityItem(
        //   icon: Icons.upload_file,
        //   iconColor: AppColors.primaryBlue,
        //   iconBgColor: AppColors.primaryBlue.withValues(alpha: 0.1),
        //   title: 'Gurung, Anjali',
        //   subtitle: 'Staff Code: #NRB-1120 • Document Re-upload',
        //   timeDesc: '1 hour ago',
        //   badgeText: 'PENDING REVIEW',
        //   badgeColor: const Color(0xFF6A5ACD),
        //   badgeBgColor: const Color(0xFF6A5ACD).withValues(alpha: 0.15),
        // ),
        // const SizedBox(height: 12),
        // _buildActivityItem(
        //   icon: Icons.fingerprint,
        //   iconColor: Colors.redAccent,
        //   iconBgColor: Colors.redAccent.withValues(alpha: 0.1),
        //   title: 'Thapa, Prem Bahadur',
        //   subtitle: 'Staff Code: #NRB-4502 • Biometric Verification',
        //   timeDesc: '8 hours ago',
        //   badgeText: 'FAILED',
        //   badgeColor: Colors.redAccent,
        //   badgeBgColor: Colors.redAccent.withValues(alpha: 0.15),
        // ),
        // const SizedBox(height: 12),
        // _buildActivityItem(
        //   icon: Icons.person_add_alt_1,
        //   iconColor: Colors.teal,
        //   iconBgColor: Colors.teal.withValues(alpha: 0.1),
        //   title: 'Lama, Pemba',
        //   subtitle: 'Staff Code: #NRB-8932 • New Enrollment',
        //   timeDesc: 'Yesterday',
        //   badgeText: 'COMPLETED',
        //   badgeColor: Colors.teal,
        //   badgeBgColor: Colors.teal.withValues(alpha: 0.15),
        // ),
      ],
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    required String subtitle,
    required String timeDesc,
    required String badgeText,
    required Color badgeColor,
    required Color badgeBgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textGrey,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                timeDesc,
                style: const TextStyle(
                  fontSize: 10,
                  color: AppColors.textGrey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeBgColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                    color: badgeColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSystemHealth() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'System Health',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: AppColors.primaryBlue,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified_user,
                  color: AppColors.primaryBlue,
                  size: 20,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Blockchain Core\nIntegrity',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'All pension ledgers are currently synchronized and encrypted via the national sovereign node.',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'UPTIME',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.6),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '99.98%',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'LAST SYNC',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.6),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Just now',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                height: 4,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: 0.9998,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Bottom navigation handled by global component
}
