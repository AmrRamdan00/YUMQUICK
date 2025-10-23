import 'package:flutter/material.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../data/services/user_session_service.dart';
import '../../onBorading/view/onboarding_screen.dart';
import '../../../../core/main_navigation/main_navigation_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  /// Determine the next screen based on user login status
  Widget _getNextScreen() {
    // Check if user is already logged in and session is valid
    if (UserSessionService.isLoggedIn() &&
        UserSessionService.isSessionValid()) {
      // User is logged in with valid session, go directly to main navigation
      return const MainNavigationScreen();
    } else {
      // User is not logged in or session is invalid, show onboarding
      return const OnboardingScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: Image.asset(
        AppAssets.splashLogo,
        width: 200,
        height: 200,
        fit: BoxFit.contain,
      ),
      backgroundColor: AppColors.yellowBase,
      nextScreen: _getNextScreen(),
      splashIconSize: 250,
      duration: 3000,
      splashTransition: SplashTransition.fadeTransition,
      animationDuration: const Duration(milliseconds: 1000),
    );
  }
}
