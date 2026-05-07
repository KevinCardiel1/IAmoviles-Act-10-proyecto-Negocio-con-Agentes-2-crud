import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myapp/models/employee_model.dart';
import 'package:myapp/models/flower_model.dart';
import 'package:myapp/router/app_router.dart';
import 'package:myapp/services/auth_service.dart';
import 'package:myapp/services/cart_service.dart';
import 'package:myapp/services/firestore_service.dart';
import 'package:myapp/providers/tab_provider.dart';
import 'package:myapp/theme/theme.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Create long-lived services and router ONCE.
  final authService = AuthService(FirebaseAuth.instance);
  final appRouter = AppRouter(authService);

  runApp(MyApp(authService: authService, appRouter: appRouter));
}

class MyApp extends StatelessWidget {
  final AuthService authService;
  final AppRouter appRouter;

  const MyApp({super.key, required this.authService, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Use .value for existing ChangeNotifier instances.
        ChangeNotifierProvider.value(value: authService),
        // Use .create for new instances.
        ChangeNotifierProvider(create: (_) => CartService()),
        ChangeNotifierProvider(create: (_) => TabProvider()),
        Provider<FirestoreService<Employee>>(
          create: (_) => FirestoreService<Employee>(
              'empleados', 
              Employee.fromFirestore, 
              (employee) => employee.toFirestore()
          ),
        ),
        Provider<FirestoreService<Flower>>(
          create: (_) => FirestoreService<Flower>(
              'flores', 
              Flower.fromFirestore, 
              (flower) => flower.toFirestore()
          ),
        ),
      ],
      child: MaterialApp.router(
        title: 'Florería Ajolote',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system, // Consider managing this with a Provider for dynamic theme switching
        routerConfig: appRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}