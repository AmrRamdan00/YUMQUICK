import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/constants/app_assets.dart';
import '../../../../../data/services/drawer_service.dart';
import '../../../Drawer/Cart/widgets/cart_badge_widget.dart';
import 'header_search_bar.dart';
import 'header_iconButton.dart';

class MenuScreenHeader extends StatelessWidget {
  final TextEditingController searchController;
  final Function(String) onSearchChanged;
  final VoidCallback? onFilterTap;

  const MenuScreenHeader({
    super.key,
    required this.searchController,
    required this.onSearchChanged,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.yellowBase,
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 50),
      child: Column(
        children: [
          // Status bar spacer to push content below status bar
          SizedBox(height: MediaQuery.of(context).padding.top),
          // Main content
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row with search bar and action icons
                Row(
                  children: [
                    Expanded(
                      child: HeaderSearchBar(
                        controller: searchController,
                        borderRadius: 30,
                        height: 35,
                        hintText: 'Search',
                        onChanged: onSearchChanged,
                        onFilterTap:
                            onFilterTap ??
                            () {
                              // TODO: Handle filter tap
                              print('Filter tapped');
                            },
                      ),
                    ),
                    const SizedBox(width: 16),
                    _buildActionIcons(context),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcons(BuildContext context) {
    return Row(
      children: [
        HeaderIconButton(
          icon: const CartBadgeWidget(iconWidth: 34, iconHeight: 34),
          onTap: () {
            DrawerService.openCartDrawer(context);
          },
        ),
        const SizedBox(width: 7),
        HeaderIconButton(
          icon: SvgPicture.asset(
            AppAssets.notificationIcon,
            width: 34,
            height: 34,
          ),
          onTap: () {
            DrawerService.openNotificationDrawer(context);
          },
        ),
        const SizedBox(width: 7),
        HeaderIconButton(
          icon: SvgPicture.asset(AppAssets.profileIcon, width: 34, height: 34),
          onTap: () {
            DrawerService.openProfileDrawer(context);
          },
        ),
      ],
    );
  }
}
