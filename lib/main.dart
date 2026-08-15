import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/auth/login_screen.dart';
import 'screens/admin/admin_dashboard.dart';
import 'screens/admin/students_list_screen.dart';
import 'screens/admin/add_student_screen.dart';
import 'screens/admin/fees_management_screen.dart';
import 'screens/admin/add_fee_payment_screen.dart';
import 'screens/admin/attendance_screen.dart';
import 'screens/admin/homework_screen.dart';
import 'screens/admin/add_homework_screen.dart';
import 'screens/admin/student_details_screen.dart';
import 'screens/admin/reports_screen.dart';
import 'screens/admin/settings_screen.dart';
import 'screens/admin/exam_results_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/admin/manage_masters_screen.dart';
import 'screens/timetable_screen.dart';
import 'screens/notice_board_screen.dart';
import 'screens/parent/parent_dashboard.dart';
import 'screens/parent/parent_attendance_screen.dart';
import 'screens/parent/parent_homework_screen.dart';
import 'screens/parent/parent_fees_screen.dart';
import 'screens/parent/parent_results_screen.dart';
import 'screens/notifications_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: TuitionApp(),
    ),
  );
}

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      path: '/admin',
      builder: (context, state) => const AdminDashboard(),
      routes: [
        GoRoute(
          path: 'timetable',
          builder: (context, state) => const TimetableScreen(),
        ),
        GoRoute(
          path: 'notices',
          builder: (context, state) => const NoticeBoardScreen(),
        ),
        GoRoute(
          path: 'masters',
          builder: (context, state) => const ManageMastersScreen(),
        ),
        GoRoute(
          path: 'students',
          builder: (context, state) => const StudentsListScreen(),
          routes: [
            GoRoute(
              path: 'add',
              builder: (context, state) => const AddStudentScreen(),
            ),
            GoRoute(
              path: 'details',
              builder: (context, state) => const StudentDetailsScreen(),
            ),
          ],
        ),
        GoRoute(
          path: 'fees',
          builder: (context, state) => const FeesManagementScreen(),
          routes: [
            GoRoute(
              path: 'add',
              builder: (context, state) => const AddFeePaymentScreen(),
            ),
          ],
        ),
        GoRoute(
          path: 'attendance',
          builder: (context, state) => const AttendanceScreen(),
        ),
        GoRoute(
          path: 'homework',
          builder: (context, state) => const HomeworkScreen(),
          routes: [
            GoRoute(
              path: 'add',
              builder: (context, state) => const AddHomeworkScreen(),
            ),
          ],
        ),
        GoRoute(
          path: 'reports',
          builder: (context, state) => const ReportsScreen(),
        ),
        GoRoute(
          path: 'settings',
          builder: (context, state) => const SettingsScreen(),
        ),
        GoRoute(
          path: 'results',
          builder: (context, state) => const ExamResultsScreen(),
          routes: [
            GoRoute(
              path: 'add',
              builder: (context, state) => const AddExamMarksScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/parent',
      builder: (context, state) => const ParentDashboard(),
      routes: [
        GoRoute(
          path: 'timetable',
          builder: (context, state) => const TimetableScreen(),
        ),
        GoRoute(
          path: 'notices',
          builder: (context, state) => const NoticeBoardScreen(),
        ),
        GoRoute(
          path: 'attendance',
          builder: (context, state) => const ParentAttendanceScreen(),
        ),
        GoRoute(
          path: 'homework',
          builder: (context, state) => const ParentHomeworkScreen(),
        ),
        GoRoute(
          path: 'fees',
          builder: (context, state) => const ParentFeesScreen(),
        ),
        GoRoute(
          path: 'results',
          builder: (context, state) => const ParentResultsScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
  ],
);

class TuitionApp extends StatelessWidget {
  const TuitionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Tuition Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1), // Indigo color
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}
