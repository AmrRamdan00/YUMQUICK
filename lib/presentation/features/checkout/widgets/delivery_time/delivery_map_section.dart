import 'package:flutter/material.dart';
import '../../../../../core/constants/app_assets.dart';

class DeliveryMapSection extends StatelessWidget {
  const DeliveryMapSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      margin: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: const DecorationImage(
          image: AssetImage(AppAssets.mapImage),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
