import 'package:flutter/material.dart';

class OrderConfirmFooter extends StatelessWidget {
  const OrderConfirmFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Text(
        'If you have any questions, please reach out\n'
        'directly to our customer support',
        textAlign: TextAlign.center,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: Colors.black87),
      ),
    );
  }
}
