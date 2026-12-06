import 'dart:async';
import 'package:flutter/material.dart';
import 'package:planit_app/features/auth/presentation/screens/login_screen.dart';
import 'package:planit_app/features/home/presentation/screens/home_screen.dart';
import 'package:planit_app/core/notifications/notification_service.dart';
import 'package:planit_app/theme/app_theme.dart';
import 'package:planit_app/features/auth/presentation/screens/register_screen.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());

  unawaited(
    NotificationService.instance.init().catchError((e) {
      debugPrint('Error inicializando notificaciones: $e');
    }),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PlanIt App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Cámbialo a ThemeMode.light si prefieres forzar el tema claro
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}