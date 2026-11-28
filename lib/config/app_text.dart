import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppText {
  AppText._();

  /// Heading font (Figma te Cormorant Garamond er moto)
  static TextStyle serif({
    double size = 24,
    FontWeight weight = FontWeight.w600,
    Color color = Colors.white,
    FontStyle style = FontStyle.normal,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.cormorantGaramond(
      fontSize: size,
      fontWeight: weight,
      color: color,
      fontStyle: style,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Body font
  static TextStyle sans({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = Colors.white,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.figtree(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}