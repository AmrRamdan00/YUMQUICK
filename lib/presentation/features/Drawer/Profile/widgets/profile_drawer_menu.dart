import 'package:flutter/material.dart';
import '../../../../../core/constants/app_assets.dart';
import '../../../../widgets/app_profile_drawer_item.dart';

typedef LogoutCallback = Future<void> Function(BuildContext context);

class ProfileDrawerMenu extends StatelessWidget {
  final LogoutCallback onLogout;

  const ProfileDrawerMenu({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ProfileDrawerItem(
            iconPath: AppAssets.cartIcon3,
            title: 'My Orders',
            
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to My Orders
              print('My Orders tapped');
            },
          ),
          ProfileDrawerItem(
            iconPath: AppAssets.profileIcon,
            iconHeight: 48,
            iconWidth: 28,
            title: 'My Profile',
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to My Profile
              print('My Profile tapped');
            },
          ),
          ProfileDrawerItem(
            iconPath: AppAssets.deliveryIcon,
            title: 'Delivery Address',
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to Delivery Address
              print('Delivery Address tapped');
            },
          ),
          ProfileDrawerItem(
            iconPath: AppAssets.paymentIcon,
            title: 'Payment Methods',
            iconHeight: 20,
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to Payment Methods
              print('Payment Methods tapped');
            },
          ),
          ProfileDrawerItem(
            iconPath: AppAssets.contactIcon,
            title: 'Contact Us',
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to Contact Us
              print('Contact Us tapped');
            },
          ),
          ProfileDrawerItem(
            iconPath: AppAssets.helpIcon,
            title: 'Help & FAQs',
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to Help & FAQs
              print('Help & FAQs tapped');
            },
          ),
          ProfileDrawerItem(
            iconPath: AppAssets.settingsIcon,
            title: 'Settings',
            onTap: () {
              Navigator.pop(context);
              // TODO: Navigate to Settings
              print('Settings tapped');
            },
          ),
          SizedBox(height: 26),
          ProfileDrawerItem(
            iconPath: AppAssets.logoutIcon,
            title: 'Log Out',
            onTap: () {
              onLogout(context);
            },
            showDivider: false, // No divider after the last item
          ),
        ],
      ),
    );
  }
}
