import 'package:flutter/material.dart';
import '../widgets/order_confirmed/animated_confirm_icon.dart';
import '../widgets/order_confirmed/order_confirm_footer.dart';
import '../widgets/order_confirmed/order_confirm_header.dart';
import '../widgets/order_confirmed/order_confirm_texts.dart';
import '../widgets/order_confirmed/track_order_button.dart';
import '../../../../core/main_navigation/main_navigation_screen.dart';
import '../../../widgets/app_navigation_bar.dart';

class OrderConfirmedScreen extends StatelessWidget {
  const OrderConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF2BD4B),
      extendBody: true,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const OrderConfirmHeader(),
          const SizedBox(height: 8),
          const AnimatedConfirmIcon(size: 160),
          const SizedBox(height: 28),
          OrderConfirmTexts(titleStyle: theme.textTheme.headlineSmall),
          const SizedBox(height: 18),
          const OrderDeliveryText(),
          const SizedBox(height: 24),
          const TrackOrderButton(),
          const SizedBox(height: 300),
          const OrderConfirmFooter(),
        ],
      ),
      bottomNavigationBar: AppNavigationBar(
        currentIndex: 3,
        onTap: (index) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const MainNavigationScreen(),
              settings: RouteSettings(arguments: {'initialTab': index}),
            ),
            (route) => false,
          );
        },
      ),
    );
  }
}
