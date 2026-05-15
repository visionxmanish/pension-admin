import 'package:go_router/go_router.dart';
import 'package:pension_admin/constants/route_constants.dart';
import 'package:pension_admin/features/add_face/add_face_screen.dart';
import 'package:pension_admin/features/add_face/success/success_screen.dart';
import 'package:pension_admin/features/add_face/failed/failure_screen.dart';
import 'package:pension_admin/features/add_pensioner/add_pensioner_screen.dart';
import 'package:pension_admin/features/auth/login_screen.dart';
import 'package:pension_admin/features/dashboard/dashboard_screen.dart';
import 'package:pension_admin/features/pensioner_profile/presentation/pensioner_profile_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: RoutePaths.auth,
    routes: [
      GoRoute(
        path: RoutePaths.auth,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.dashboard,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: RoutePaths.addFace,
        builder: (context, state) => const AddNewFaceScreen(),
      ),
      GoRoute(
        path: RoutePaths.successScreen,
        builder: (context, state) => const SuccessScreen(),
      ),
      GoRoute(
        path: RoutePaths.failedScreen,
        builder: (context, state) => const FailureScreen(),
      ),

      GoRoute(
        path: RoutePaths.addPensioner,
        builder: (context, state) => const AddPensionerScreen(),
      ),
      GoRoute(
        path: RoutePaths.pensionerProfile,
        builder: (context, state) =>
            PensionerProfileScreen(pensionerId: state.extra as String),
      ),
    ],
  );
}
