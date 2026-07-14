import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Reusable widget for empty states.
class EmptyStateWidget extends StatelessWidget {
  final String messageKey;
  final IconData icon;

  const EmptyStateWidget({
    super.key,
    required this.messageKey,
    this.icon = Icons.inbox,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64.r, color: Colors.grey),
          SizedBox(height: 16.h),
          Text(messageKey.tr(), style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
