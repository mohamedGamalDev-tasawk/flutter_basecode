import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Defines the text styles used across the application.
class AppTextStyles {
  static TextStyle get h1 =>
      TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold);
  static TextStyle get h2 =>
      TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold);
  static TextStyle get h3 =>
      TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600);
  static TextStyle get h4 =>
      TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600);
  static TextStyle get body =>
      TextStyle(fontSize: 16.sp, fontWeight: FontWeight.normal);
  static TextStyle get caption =>
      TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400);
  static TextStyle get button =>
      TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600);
}
