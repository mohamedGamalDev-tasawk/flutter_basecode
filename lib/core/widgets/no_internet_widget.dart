import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_button.dart';

/// Full screen no internet indicator widget.
class NoInternetWidget extends StatelessWidget {
  final VoidCallback onRetry;

  const NoInternetWidget({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wifi_off, size: 80.r, color: Colors.grey),
            SizedBox(height: 16.h),
            Text(
              'no_internet'.tr(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 24.h),
            CustomButton(label: 'retry'.tr(), onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
