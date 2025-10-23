import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/main_navigation/main_navigation_screen.dart';
import '../../../widgets/app_navigation_bar.dart';
import '../widgets/delivery_time/delivery_time_header.dart';
import '../widgets/delivery_time/delivery_address_section.dart';
import '../widgets/delivery_time/delivery_map_section.dart';
import '../widgets/delivery_time/delivery_tracking_section.dart';

class DeliveryTimeScreen extends StatelessWidget {
  const DeliveryTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.yellowBase,
      extendBody: true,
      body: Column(
        children: [
          // Header
          DeliveryTimeHeader(onBackPressed: () => Navigator.of(context).pop()),

          // Main content with white container
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(22),
                  topRight: Radius.circular(22),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Shipping Address Section
                    const DeliveryAddressSection(
                      address: "778 Locust View Drive Oaklanda, CA",
                    ),

                    // Map Section
                    const DeliveryMapSection(),

                    // Delivery Tracking Section
                    const DeliveryTrackingSection(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppNavigationBar(
        currentIndex: 3, // Orders tab highlighted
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
