import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/attendance/presentation/attendance_hub_screen.dart';
import '../../features/attendance/presentation/central_register_screen.dart';
import '../../features/attendance/presentation/daily_summary_screen.dart';
import '../../features/attendance/presentation/site_attendance_screen.dart';
import '../../features/auth/presentation/auth_state_provider.dart';
import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/customers/presentation/add_customer_screen.dart';
import '../../features/customers/presentation/customer_list_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/payments/presentation/payment_history_screen.dart';
import '../../features/payments/presentation/record_advance_screen.dart';
import '../../features/payments/presentation/weekly_settlement_screen.dart';
import '../../features/payments/presentation/worker_payment_details_screen.dart';
import '../../features/reports/presentation/commission_report_screen.dart';
import '../../features/reports/presentation/export_report_screen.dart';
import '../../features/reports/presentation/reports_hub_screen.dart';
import '../../features/settings/presentation/language_selection_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/work_sites/presentation/add_work_site_screen.dart';
import '../../features/work_sites/presentation/assign_workers_screen.dart';
import '../../features/work_sites/presentation/work_site_details_screen.dart';
import '../../features/work_sites/presentation/work_site_list_screen.dart';
import '../../features/workers/presentation/worker_form_screen.dart';
import '../../features/workers/presentation/worker_list_screen.dart';
import '../../features/workers/presentation/worker_profile_screen.dart';
import 'app_routes.dart';
import 'main_scaffold.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  final authStatus = ref.watch(authStateProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    redirect: (context, state) {
      final path = state.matchedLocation;
      final isAuthRoute = path == AppRoutes.login ||
          path == AppRoutes.register ||
          path == AppRoutes.forgotPassword ||
          path == AppRoutes.language;

      if (path == AppRoutes.splash) return null;

      if (authStatus == AppAuthStatus.unauthenticated && !isAuthRoute) {
        return AppRoutes.login;
      }
      if (authStatus == AppAuthStatus.authenticated &&
          (path == AppRoutes.login ||
              path == AppRoutes.register ||
              path == AppRoutes.forgotPassword)) {
        return AppRoutes.home;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (_, __) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (_, __) => const ForgotPasswordScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, __, shell) => MainScaffold(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (_, __) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.attendance,
                builder: (_, __) => const AttendanceHubScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.workers,
                builder: (_, __) => const WorkerListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.payments,
                builder: (_, __) => const WeeklySettlementScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.reports,
                builder: (_, __) => const ReportsHubScreen(),
              ),
            ],
          ),
        ],
      ),
      // Workers (07-09)
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.addWorker,
        builder: (_, __) => const WorkerFormScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.editWorker,
        builder: (_, state) =>
            WorkerFormScreen(workerId: state.pathParameters['id']),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.workerProfile,
        builder: (_, state) =>
            WorkerProfileScreen(workerId: state.pathParameters['id']!),
      ),
      // Customers (10-11)
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.customers,
        builder: (_, __) => const CustomerListScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.addCustomer,
        builder: (_, __) => const AddCustomerScreen(),
      ),
      // Work Sites (12-15)
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.workSites,
        builder: (_, __) => const WorkSiteListScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.addWorkSite,
        builder: (_, __) => const AddWorkSiteScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.workSiteDetails,
        builder: (_, state) =>
            WorkSiteDetailsScreen(siteId: state.pathParameters['id']!),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.assignWorkers,
        builder: (_, state) =>
            AssignWorkersScreen(siteId: state.pathParameters['id']!),
      ),
      // Attendance (17-19)
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.siteAttendance,
        builder: (_, state) =>
            SiteAttendanceScreen(siteId: state.pathParameters['siteId']!),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.centralRegister,
        builder: (_, __) => const CentralRegisterScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.dailySummary,
        builder: (_, __) => const DailySummaryScreen(),
      ),
      // Payments & Advances (21-23)
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.workerPaymentDetails,
        builder: (_, state) => WorkerPaymentDetailsScreen(
          workerId: state.pathParameters['id']!,
          startIso: state.uri.queryParameters['start'],
          endIso: state.uri.queryParameters['end'],
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.recordAdvance,
        builder: (_, __) => const RecordAdvanceScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.paymentHistory,
        builder: (_, __) => const PaymentHistoryScreen(),
      ),
      // Reports (24, 26)
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.commissionReport,
        builder: (_, __) => const CommissionReportScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.exportReport,
        builder: (_, __) => const ExportReportScreen(),
      ),
      // Settings (27-28)
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.settings,
        builder: (_, __) => const SettingsScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.language,
        builder: (_, __) => const LanguageSelectionScreen(),
      ),
    ],
  );
});
