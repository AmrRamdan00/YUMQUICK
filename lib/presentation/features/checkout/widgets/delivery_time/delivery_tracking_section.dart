import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';

class DeliveryTrackingSection extends StatefulWidget {
  const DeliveryTrackingSection({super.key});

  @override
  State<DeliveryTrackingSection> createState() =>
      _DeliveryTrackingSectionState();
}

class _DeliveryTrackingSectionState extends State<DeliveryTrackingSection> {
  Timer? _timer;
  int _remainingSeconds = 25 * 60; // 25 minutes in seconds
  int _currentStep = 0;

  // Status steps with their durations (in seconds from start)
  final List<Map<String, dynamic>> _deliverySteps = [
    {
      'title': 'Your order has been accepted',
      'time': '2 min',
      'duration': 2 * 60,
    },
    {
      'title': 'The restaurant is preparing your order',
      'time': '5 min',
      'duration': 7 * 60,
    },
    {
      'title': 'The delivery is on his way',
      'time': '10 min',
      'duration': 17 * 60,
    },
    {
      'title': 'Your order has been delivered',
      'time': '8 min',
      'duration': 25 * 60,
    },
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
          _updateCurrentStep();
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _updateCurrentStep() {
    int totalSeconds = 25 * 60;
    int elapsedSeconds = totalSeconds - _remainingSeconds;

    for (int i = 0; i < _deliverySteps.length; i++) {
      if (elapsedSeconds >= _deliverySteps[i]['duration']) {
        _currentStep = i + 1;
      }
    }
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Delivery Time Section
        Text(
          'Delivery Time',
          style: AppTheme.agSubtitle.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.font,
          ),
        ),

        const SizedBox(height: 16),

        // Estimated Delivery Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Estimated Delivery',
              style: AppTheme.agParagraph.copyWith(
                color: AppColors.grey,
                fontSize: 14,
              ),
            ),
            Text(
              _formatTime(_remainingSeconds),
              style: AppTheme.agParagraph.copyWith(
                color: AppColors.orangeBase,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),

        const SizedBox(height: 2),

        // Divider line
        Divider(color: AppColors.orangeBase.withOpacity(0.3), thickness: 1),

        const SizedBox(height: 16),

        // Delivery Status Items
        ...List.generate(_deliverySteps.length, (index) {
          bool isCompleted = index < _currentStep;
          bool isActive =
              index == _currentStep && _currentStep < _deliverySteps.length;

          return Column(
            children: [
              _buildDeliveryStatus(
                _deliverySteps[index]['title'],
                _deliverySteps[index]['time'],
                isCompleted: isCompleted,
                isActive: isActive,
              ),
              if (index < _deliverySteps.length - 1) const SizedBox(height: 12),
            ],
          );
        }),

        const SizedBox(height: 32),

        // Action Button
        Center(
          child: SizedBox(
            width: 200,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFFDECF),
                foregroundColor: AppColors.orangeBase,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text(
                'Return Home',
                style: AppTheme.agParagraph.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.orangeBase,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDeliveryStatus(
    String title,
    String time, {
    bool isCompleted = false,
    bool isActive = false,
  }) {
    return Row(
      children: [
        // Status indicator
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted
                ? AppColors.orangeBase
                : isActive
                ? AppColors.orangeBase
                : AppColors.grey.withOpacity(0.3),
          ),
          child: isCompleted
              ? const Icon(Icons.check, color: Colors.white, size: 14)
              : isActive
              ? Container(
                  margin: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                )
              : null,
        ),

        const SizedBox(width: 12),

        // Status text
        Expanded(
          child: Text(
            title,
            style: AppTheme.agParagraph.copyWith(
              color: isCompleted || isActive ? AppColors.font : AppColors.grey,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),

        // Time
        Text(
          time,
          style: AppTheme.agParagraph.copyWith(
            color: AppColors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
