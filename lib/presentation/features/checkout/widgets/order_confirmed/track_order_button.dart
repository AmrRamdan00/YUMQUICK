import 'package:flutter/material.dart';
import '../../view/delivery_time_screen.dart';

class TrackOrderButton extends StatelessWidget {
  const TrackOrderButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const DeliveryTimeScreen()));
        },
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFFE3562A),
          textStyle: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        child: const Text('Track my order'),
      ),
    );
  }
}
