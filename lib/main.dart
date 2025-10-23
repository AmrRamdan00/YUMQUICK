import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'data/services/user_session_service.dart';
import 'presentation/features/Launch/view/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await UserSessionService.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YUMQUICK',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
