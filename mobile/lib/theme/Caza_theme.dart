import 'package:flutter/material.dart';

/// Paleta CazaCupones (la misma del splash, login y registro).
class CazaColors {
  static const white = Colors.white;
  static const green = Color(0xFF1F6B3A);
  static const greenDark = Color(0xFF0F3D2E);
  static const greenLight = Color(0xFF8CC49A);
  static const greenMid = Color(0xFF4F9D69);
  static const orange = Color(0xFFF28C28);
  static const building = Color(0xFFF8E3BF);
  static const fieldBg = Color(0xFFF4F8F5);
}

/// Tema compartido. Úsalo así:
///   Theme(data: CazaTheme.of(context), child: ...)
/// (también puedes asignarlo en MaterialApp(theme: ...) para que aplique
/// a toda la app).
class CazaTheme {
  static ThemeData of(BuildContext context) {
    final base = Theme.of(context);

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: color, width: width),
        );

    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        primary: CazaColors.green,
        onPrimary: Colors.white,
        secondary: CazaColors.orange,
        onSecondary: Colors.white,
        error: CazaColors.orange,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: CazaColors.greenDark,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        actionsIconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 19,
          fontWeight: FontWeight.w800,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CazaColors.fieldBg,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        labelStyle: TextStyle(color: CazaColors.greenDark.withOpacity(0.65)),
        floatingLabelStyle: const TextStyle(
          color: CazaColors.green,
          fontWeight: FontWeight.w600,
        ),
        prefixIconColor: CazaColors.green,
        suffixIconColor: CazaColors.greenMid,
        enabledBorder: border(CazaColors.greenLight.withOpacity(0.5)),
        disabledBorder: border(CazaColors.greenLight.withOpacity(0.3)),
        focusedBorder: border(CazaColors.green, 1.8),
        errorBorder: border(CazaColors.orange),
        focusedErrorBorder: border(CazaColors.orange, 1.8),
        errorStyle: const TextStyle(color: CazaColors.orange),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: CazaColors.greenDark,
          foregroundColor: Colors.white,
          disabledBackgroundColor: CazaColors.greenDark.withOpacity(0.5),
          disabledForegroundColor: Colors.white70,
          minimumSize: const Size(0, 50),
          elevation: 3,
          shadowColor: Colors.black38,
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: CazaColors.orange,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 46),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: CazaColors.greenDark,
          minimumSize: const Size(0, 48),
          side: const BorderSide(color: CazaColors.green, width: 1.4),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: CazaColors.green,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: CazaColors.orange,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: CazaColors.greenLight.withOpacity(0.45)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(26),
        ),
        titleTextStyle: const TextStyle(
          color: CazaColors.greenDark,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: CazaColors.greenDark,
        contentTextStyle: const TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: CazaColors.greenLight.withOpacity(0.45),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: CazaColors.green,
      ),
    );
  }
}