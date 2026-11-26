import 'package:flutter/material.dart';

class AppColor {
  static const Color kBgColor = Color(0xFF0B1020);
  static const Color kFaBuColor = Color(0xFF8B5CF6);
  static const Color kCardColor = Color(0xFF151D32);
  static const Color kWhiteColor = Color(0xFFF4F6FF);
  static const Color kMutedColor = Color(0xFF9AA7C2);
  static const Color kBorderColor = Color(0xFF27324B);
  static const Color kMintColor = Color(0xFF55E6C1);
  static const int gradientStart = 0xFF8B5CF6;
  static const int gradientEnd = 0xFF36C8F5;
  static const LinearGradient primaryGradientColor = LinearGradient(
    colors: [Color(gradientStart), Color(gradientEnd)],
    begin: Alignment.topLeft, end: Alignment.bottomRight,
  );
}
