import 'package:flutter/material.dart';

class ColorUtils {
  static Color fromHex(String? hexString, {Color fallback = const Color(0xFF3B82F6)}) {
    if (hexString == null || hexString.trim().isEmpty) return fallback;
    final clean = hexString.trim().replaceFirst('#', '');
    if (clean.length == 6) {
      return Color(int.parse('FF$clean', radix: 16));
    }
    if (clean.length == 8) {
      return Color(int.parse(clean, radix: 16));
    }
    return fallback;
  }

  static String toHex(Color color) {
    final rgb = color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2);
    return '#${rgb.toUpperCase()}';
  }
}