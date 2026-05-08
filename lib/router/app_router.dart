import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/services/auth_service.dart';
import 'package:myapp/screens/auth/login_screen.dart';
import 'package:myapp/screens/auth/register_screen.dart';
import 'package:myapp/screens/auth/forgot_password_screen.dart';
import 'package:myapp/screens/admin/admin_screen.dart';
import 'package:myapp/screens/admin/flower_management_screen.dart';
import 'package:myapp/screens/admin/employee_management_screen.dart';

class AppRouter {
  final AuthService authService;

  AppRouter(this.authService);

  late final GoRouter router = GoRouter(
    initialLocation: '/login',
    refreshListenable: authService,
    redirect: (BuildContext context, GoRouterState state) {
      final isAuthenticated = authService.isAuthenticated;
      final isLoggingIn = state.matchedLocation == '/login' ||
          state.matchedLocation == '/register' ||
          state.matchedLocation == '/forgot-password';

      // If the user is not authenticated and not on a login/register page, redirect to login.
      if (!isAuthenticated && !isLoggingIn) {
        return '/login';
      }

      // If the user is authenticated and tries to access login/register, redirect to admin.
      if (isAuthenticated && isLoggingIn) {
        return '/admin'; // Always redirect to admin/CRUD after login
      }

      return null; // No redirection needed
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterScreen()),
      GoRoute(
          path: '/forgot-password',
          builder: (context, state) => const ForgotPasswordScreen()),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminScreen(),
        routes: [
          GoRoute(
              path: 'flowers',
              builder: (context, state) => const FlowerManagementScreen()),
          GoRoute(
              path: 'employees',
              builder: (context, state) => const EmployeeManagementScreen()),
        ],
      ),
      // The /user route is kept in case you want a separate user dashboard later
    ],
  );
}
