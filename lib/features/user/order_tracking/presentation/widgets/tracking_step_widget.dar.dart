import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../domain/entities/tracking_step_entity.dart';

class TrackingStepWidget extends StatelessWidget {
  final TrackingStepEntity step;
  final bool isLast;

  const TrackingStepWidget({
    super.key,
    required this.step,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;

    switch (step.status) {
      case StepStatus.completed:
        color = Colors.green;
        icon = Icons.check_circle;
        break;

      case StepStatus.active:
        color = Colors.orange;
        icon = Icons.radio_button_checked;
        break;

      case StepStatus.cancelled:
        color = Colors.red;
        icon = Icons.cancel;
        break;

      case StepStatus.pending:
      default:
        color = Colors.grey;
        icon = Icons.radio_button_unchecked;
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Icon(
                icon,
                color: color,
                size: 22.r,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2.w,
                    color: color.withOpacity(.4),
                  ),
                ),
            ],
          ),

          SizedBox(width: 16.w),

          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.title,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),

                  SizedBox(height: 4.h),

                  Text(
                    step.description,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}