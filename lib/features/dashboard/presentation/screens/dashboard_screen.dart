import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:student_management_system/core/theme/app_theme.dart';
import 'package:student_management_system/core/enums/user_role.dart';
import 'package:student_management_system/presentation/providers/app_providers.dart';
import 'package:student_management_system/features/shared/presentation/widgets/app_button.dart';
import 'package:student_management_system/features/shared/presentation/widgets/app_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'EduSys Dashboard',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => context.go('/profile'),
            icon: const Icon(Icons.person_outline),
          ),
          IconButton(
            onPressed: () => context.go('/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: _buildDashboardContent(context, authState),
      floatingActionButton: _buildFloatingActionButton(authState),
    );
  }

  Widget _buildDashboardContent(BuildContext context, AuthState authState) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Section
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back, ${authState.userName ?? 'User'}!',
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${authState.userRole?.displayName ?? 'Student'} Dashboard',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(
                      authState.userRole?.icon ?? '🎓',
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      authState.userRole?.displayName ?? 'Student',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          
          // Quick Actions
          Text(
            'Quick Actions',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          _buildQuickActions(context, authState),
          const SizedBox(height: 20),
          
          // Recent Activity
          Text(
            'Recent Activity',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          _buildRecentActivity(context, authState),
          const SizedBox(height: 20),
          
          // Statistics
          Text(
            'Statistics',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          _buildStatistics(context, authState),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, AuthState authState) {
    final actions = _getQuickActionsForRole(authState.userRole);
    
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.5,
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        final action = actions[index];
        return AppCard(
          onTap: action.onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                action.icon,
                size: 32,
                color: AppTheme.primaryColor,
              ),
              const SizedBox(height: 8),
              Text(
                action.title,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRecentActivity(BuildContext context, AuthState authState) {
    final activities = _getRecentActivitiesForRole(authState.userRole);
    
    return Column(
      children: activities.map((activity) {
        return AppCardListTile(
          leading: Icon(
            activity.icon,
            color: activity.color,
          ),
          title: Text(
            activity.title,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Text(
            activity.subtitle,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          trailing: Text(
            activity.time,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
            ),
          ),
          onTap: activity.onTap,
        );
      }).toList(),
    );
  }

  Widget _buildStatistics(BuildContext context, AuthState authState) {
    final stats = _getStatisticsForRole(authState.userRole);
    
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.2,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return AppCardStats(
          title: stat.title,
          value: stat.value,
          change: stat.change,
          isPositiveChange: stat.isPositive,
          icon: stat.icon,
        );
      },
    );
  }

  Widget? _buildFloatingActionButton(AuthState authState) {
    final fabAction = _getFloatingActionForRole(authState.userRole);
    
    if (fabAction == null) return null;
    
    return FloatingActionButton(
      onPressed: fabAction.onTap,
      backgroundColor: AppTheme.primaryColor,
      foregroundColor: Colors.white,
      child: Icon(fabAction.icon),
    );
  }

  List<QuickAction> _getQuickActionsForRole(UserRole? role) {
    switch (role) {
      case UserRole.student:
        return [
          QuickAction(
            title: 'View Grades',
            icon: Icons.grade_outlined,
            onTap: () {},
          ),
          QuickAction(
            title: 'Attendance',
            icon: Icons.calendar_today_outlined,
            onTap: () {},
          ),
          QuickAction(
            title: 'Assignments',
            icon: Icons.assignment_outlined,
            onTap: () {},
          ),
          QuickAction(
            title: 'Timetable',
            icon: Icons.schedule_outlined,
            onTap: () {},
          ),
        ];
      case UserRole.parent:
        return [
          QuickAction(
            title: 'Child Progress',
            icon: Icons.trending_up_outlined,
            onTap: () {},
          ),
          QuickAction(
            title: 'Fee Status',
            icon: Icons.payment_outlined,
            onTap: () {},
          ),
          QuickAction(
            title: 'Messages',
            icon: Icons.message_outlined,
            onTap: () {},
          ),
          QuickAction(
            title: 'Announcements',
            icon: Icons.announcement_outlined,
            onTap: () {},
          ),
        ];
      case UserRole.teacher:
        return [
          QuickAction(
            title: 'Take Attendance',
            icon: Icons.check_circle_outline,
            onTap: () {},
          ),
          QuickAction(
            title: 'Grade Assignments',
            icon: Icons.grading_outlined,
            onTap: () {},
          ),
          QuickAction(
            title: 'Create Assignment',
            icon: Icons.add_circle_outline,
            onTap: () {},
          ),
          QuickAction(
            title: 'Student Reports',
            icon: Icons.assessment_outlined,
            onTap: () {},
          ),
        ];
      case UserRole.admin:
        return [
          QuickAction(
            title: 'User Management',
            icon: Icons.people_outline,
            onTap: () {},
          ),
          QuickAction(
            title: 'Analytics',
            icon: Icons.analytics_outlined,
            onTap: () {},
          ),
          QuickAction(
            title: 'System Settings',
            icon: Icons.settings_outlined,
            onTap: () {},
          ),
          QuickAction(
            title: 'Reports',
            icon: Icons.description_outlined,
            onTap: () {},
          ),
        ];
      default:
        return [];
    }
  }

  List<RecentActivity> _getRecentActivitiesForRole(UserRole? role) {
    switch (role) {
      case UserRole.student:
        return [
          RecentActivity(
            title: 'Math Assignment Submitted',
            subtitle: 'Algebra Chapter 5',
            icon: Icons.assignment_turned_in_outlined,
            color: AppTheme.successColor,
            time: '2 hours ago',
            onTap: () {},
          ),
          RecentActivity(
            title: 'Science Class Attended',
            subtitle: 'Physics - Newton\'s Laws',
            icon: Icons.school_outlined,
            color: AppTheme.primaryColor,
            time: 'Yesterday',
            onTap: () {},
          ),
        ];
      case UserRole.parent:
        return [
          RecentActivity(
            title: 'Fee Payment Received',
            subtitle: 'Monthly Tuition Fee',
            icon: Icons.payment_outlined,
            color: AppTheme.successColor,
            time: '1 day ago',
            onTap: () {},
          ),
          RecentActivity(
            title: 'Progress Report Generated',
            subtitle: 'Quarter 1, 2024',
            icon: Icons.assessment_outlined,
            color: AppTheme.infoColor,
            time: '3 days ago',
            onTap: () {},
          ),
        ];
      case UserRole.teacher:
        return [
          RecentActivity(
            title: 'Attendance Marked',
            subtitle: 'Class 10A - 45 students',
            icon: Icons.check_circle_outline,
            color: AppTheme.successColor,
            time: 'Today',
            onTap: () {},
          ),
          RecentActivity(
            title: 'Assignment Created',
            subtitle: 'History - World War II',
            icon: Icons.assignment_outlined,
            color: AppTheme.primaryColor,
            time: 'Yesterday',
            onTap: () {},
          ),
        ];
      case UserRole.admin:
        return [
          RecentActivity(
            title: 'New User Registered',
            subtitle: 'Teacher - John Smith',
            icon: Icons.person_add_outlined,
            color: AppTheme.successColor,
            time: 'Today',
            onTap: () {},
          ),
          RecentActivity(
            title: 'System Backup Completed',
            subtitle: 'Database backup successful',
            icon: Icons.backup_outlined,
            color: AppTheme.infoColor,
            time: 'Yesterday',
            onTap: () {},
          ),
        ];
      default:
        return [];
    }
  }

  List<Statistic> _getStatisticsForRole(UserRole? role) {
    switch (role) {
      case UserRole.student:
        return [
          Statistic(
            title: 'Attendance',
            value: '95%',
            change: '+2%',
            isPositive: true,
            icon: Icons.calendar_today_outlined,
          ),
          Statistic(
            title: 'Average Grade',
            value: 'A-',
            change: '+0.5',
            isPositive: true,
            icon: Icons.grade_outlined,
          ),
          Statistic(
            title: 'Assignments',
            value: '12/15',
            change: '3 pending',
            isPositive: false,
            icon: Icons.assignment_outlined,
          ),
          Statistic(
            title: 'Classes',
            value: '8',
            change: 'All attended',
            isPositive: true,
            icon: Icons.school_outlined,
          ),
        ];
      case UserRole.parent:
        return [
          Statistic(
            title: 'Child Attendance',
            value: '92%',
            change: '-1%',
            isPositive: false,
            icon: Icons.calendar_today_outlined,
          ),
          Statistic(
            title: 'Fee Status',
            value: 'Paid',
            change: 'Next due: 15th',
            isPositive: true,
            icon: Icons.payment_outlined,
          ),
          Statistic(
            title: 'Messages',
            value: '5',
            change: '2 unread',
            isPositive: false,
            icon: Icons.message_outlined,
          ),
          Statistic(
            title: 'Progress',
            value: 'Good',
            change: 'Stable',
            isPositive: true,
            icon: Icons.trending_up_outlined,
          ),
        ];
      case UserRole.teacher:
        return [
          Statistic(
            title: 'Students',
            value: '45',
            change: '+2 new',
            isPositive: true,
            icon: Icons.people_outline,
          ),
          Statistic(
            title: 'Classes',
            value: '4',
            change: 'All active',
            isPositive: true,
            icon: Icons.school_outlined,
          ),
          Statistic(
            title: 'Assignments',
            value: '8',
            change: '2 to grade',
            isPositive: false,
            icon: Icons.assignment_outlined,
          ),
          Statistic(
            title: 'Attendance Rate',
            value: '94%',
            change: '+3%',
            isPositive: true,
            icon: Icons.check_circle_outline,
          ),
        ];
      case UserRole.admin:
        return [
          Statistic(
            title: 'Total Users',
            value: '1,245',
            change: '+25',
            isPositive: true,
            icon: Icons.people_outline,
          ),
          Statistic(
            title: 'Active Students',
            value: '980',
            change: '+15',
            isPositive: true,
            icon: Icons.school_outlined,
          ),
          Statistic(
            title: 'System Uptime',
            value: '99.9%',
            change: 'Stable',
            isPositive: true,
            icon: Icons.monitor_heart_outlined,
          ),
          Statistic(
            title: 'Storage Used',
            value: '65%',
            change: '+5%',
            isPositive: false,
            icon: Icons.storage_outlined,
          ),
        ];
      default:
        return [];
    }
  }

  FloatingAction? _getFloatingActionForRole(UserRole? role) {
    switch (role) {
      case UserRole.student:
        return FloatingAction(
          icon: Icons.add,
          onTap: () {},
        );
      case UserRole.parent:
        return FloatingAction(
          icon: Icons.message,
          onTap: () {},
        );
      case UserRole.teacher:
        return FloatingAction(
          icon: Icons.add,
          onTap: () {},
        );
      case UserRole.admin:
        return FloatingAction(
          icon: Icons.add,
          onTap: () {},
        );
      default:
        return null;
    }
  }
}

class QuickAction {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  QuickAction({
    required this.title,
    required this.icon,
    required this.onTap,
  });
}

class RecentActivity {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String time;
  final VoidCallback onTap;

  RecentActivity({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.time,
    required this.onTap,
  });
}

class Statistic {
  final String title;
  final String value;
  final String? change;
  final bool isPositive;
  final IconData icon;

  Statistic({
    required this.title,
    required this.value,
    this.change,
    required this.isPositive,
    required this.icon,
  });
}

class FloatingAction {
  final IconData icon;
  final VoidCallback onTap;

  FloatingAction({
    required this.icon,
    required this.onTap,
  });
}