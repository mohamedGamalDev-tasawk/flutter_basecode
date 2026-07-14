import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_button.dart';

/// Reusable widget to display an error state.
class ErrorStateWidget extends StatelessWidget {
  final String messageKey;
  final VoidCallback onRetry;

  const ErrorStateWidget({
    super.key,
    required this.messageKey,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64.r, color: Colors.red),
          SizedBox(height: 16.h),
          Text(messageKey.tr(), textAlign: TextAlign.center),
          SizedBox(height: 16.h),
          CustomButton(label: 'retry'.tr(), onPressed: onRetry),
        ],
      ),
    );
  }
}
