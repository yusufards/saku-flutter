import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SakuColors {
  static const Color headerDeep = Color(0xFF0E3A4A);
  static const Color headerMid = Color(0xFF5B8C8D);
  static const Color headerSage = Color(0xFF98BEB8);
  static const Color headerMint = Color(0xFFCFE6DC);

  static const Color bg = Color(0xFFFFFFFF);
  static const Color card = Color(0xFFF6F7F7);
  static const Color pill = Color(0xFFEEF0F0);
  static const Color ink = Color(0xFF101314);
  static const Color muted = Color(0xFF9AA0A3);
  static const Color mutedDark = Color(0xFF6B7778);
  static const Color border = Color(0xFFE8EBEB);
  static const Color barMuted = Color(0xFFDFE3E3);
  static const Color success = Color(0xFF1F6E5C);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.30, 0.56, 0.78, 1.0],
    colors: [
      headerDeep,
      Color(0xFF3E7279),
      headerSage,
      headerMint,
      bg,
    ],
  );

  static const LinearGradient headerCompactGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.55, 1.0],
    colors: [
      headerDeep,
      headerMid,
      Color(0xFFB8D6CD),
    ],
  );

  static const LinearGradient bannerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.55, 1.0],
    colors: [
      headerDeep,
      Color(0xFF528382),
      Color(0xFFB8D8CC),
    ],
  );

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.34, 0.68, 1.0],
    colors: [
      headerDeep,
      Color(0xFF4E8183),
      Color(0xFFB8D9CD),
      bg,
    ],
  );
}

class SakuTheme {
  static ThemeData light() {
    final base = ThemeData.light(useMaterial3: true);
    final textTheme = GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
      bodyColor: SakuColors.ink,
      displayColor: SakuColors.ink,
    );

    return base.copyWith(
      scaffoldBackgroundColor: SakuColors.bg,
      colorScheme: const ColorScheme.light(
        primary: SakuColors.ink,
        secondary: SakuColors.headerDeep,
        surface: SakuColors.bg,
      ),
      textTheme: textTheme,
      splashFactory: InkSparkle.splashFactory,
    );
  }

  static TextStyle labelUpper({
    Color color = SakuColors.muted,
    double fontSize = 10.5,
    FontWeight fontWeight = FontWeight.w500,
    double letterSpacing = 0.6,
  }) {
    return GoogleFonts.plusJakartaSans(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle amount({
    double fontSize = 36,
    FontWeight fontWeight = FontWeight.w600,
    Color color = SakuColors.ink,
    double letterSpacing = -1.2,
  }) {
    return GoogleFonts.plusJakartaSans(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }
}

/// Format angka ke Rupiah Indonesia: 128450000 -> "Rp 128.450.000"
String formatRupiah(num value, {bool showSign = false}) {
  final isNeg = value < 0;
  final intPart = value.abs().floor().toString();
  final buffer = StringBuffer();
  for (int i = 0; i < intPart.length; i++) {
    final reverseIdx = intPart.length - i;
    buffer.write(intPart[i]);
    if (reverseIdx > 1 && reverseIdx % 3 == 1) {
      buffer.write('.');
    }
  }
  final prefix = showSign ? (isNeg ? '-' : '+') : (isNeg ? '-' : '');
  return '${prefix}Rp $buffer';
}

String extractDecimals(double value) {
  final dec = ((value.abs() - value.abs().floor()) * 100).round();
  return ',${dec.toString().padLeft(2, '0')}';
}
