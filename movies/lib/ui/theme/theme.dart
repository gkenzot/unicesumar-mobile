import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Colors
const darkScreenBackground = Color(0xFF111111);
const darkSearchBarBackground = Color(0xFF1E1E1E);
const lightScreenBackground = Color(0xFFF7F7F5);
const lightSearchBarBackground = Color(0xFFE8ECEF);
const screenBackground = darkScreenBackground;
const searchBarBackground = darkSearchBarBackground;
const primaryButton = Color(0xFFD9D9D9);
const posterBorder = Color(0xFFB5A9A9);
const buttonGrey = Color(0xFF504F4F);

var roboto = GoogleFonts.roboto();

var largeTitle = roboto.copyWith(
  fontSize: 24,
  fontWeight: FontWeight.w600,
  color: Colors.white,
);
var heading1 = roboto.copyWith(
  fontSize: 20,
  fontWeight: FontWeight.w600,
  color: Colors.white,
);
var heading2 = roboto.copyWith(
  fontSize: 18,
  fontWeight: FontWeight.w600,
  color: Colors.white,
);
var body1Regular = roboto.copyWith(
  fontSize: 16,
  fontWeight: FontWeight.w400,
  color: Colors.white,
);
var body1Bold = roboto.copyWith(
  fontSize: 16,
  fontWeight: FontWeight.w700,
  color: Colors.white,
);
var body2Regular = roboto.copyWith(
  fontSize: 14,
  fontWeight: FontWeight.w400,
  color: Colors.white,
);
var body2Bold = roboto.copyWith(
  fontSize: 14,
  fontWeight: FontWeight.w700,
  color: Colors.white,
);
var caption = roboto.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w400,
  color: Colors.white,
);
var body3Regular = roboto.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w400,
  color: Colors.white,
);
var body3Bold = roboto.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w700,
  color: Colors.white,
);
var verySmallText = roboto.copyWith(
  fontSize: 10,
  fontWeight: FontWeight.w400,
  color: Colors.white,
);

TextTheme _buildTextTheme(Color color) {
  final base = GoogleFonts.roboto(color: color);
  return Typography.material2021().englishLike.copyWith(
    headlineLarge: base.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
    headlineMedium: base.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
    headlineSmall: base.copyWith(fontSize: 14, fontWeight: FontWeight.w400),
    titleLarge: base.copyWith(fontSize: 24, fontWeight: FontWeight.w600),
    titleMedium: base.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
    titleSmall: base.copyWith(fontSize: 14, fontWeight: FontWeight.w700),
    bodyLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.w400),
    bodyMedium: base.copyWith(fontSize: 14, fontWeight: FontWeight.w400),
    bodySmall: base.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
    labelLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.w700),
    labelMedium: base.copyWith(fontSize: 14, fontWeight: FontWeight.w700),
    labelSmall: base.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
  );
}

ThemeData createTheme() => createDarkTheme();

ThemeData createDarkTheme() {
  return _createTheme(
    brightness: Brightness.dark,
    background: darkScreenBackground,
    searchBackground: darkSearchBarBackground,
    textColor: Colors.white,
    selectedColor: Colors.white,
    unselectedColor: posterBorder,
    indicatorColor: posterBorder,
  );
}

ThemeData createLightTheme() {
  return _createTheme(
    brightness: Brightness.light,
    background: lightScreenBackground,
    searchBackground: lightSearchBarBackground,
    textColor: const Color(0xFF191919),
    selectedColor: const Color(0xFFB3261E),
    unselectedColor: const Color(0xFF5F6368),
    indicatorColor: const Color(0xFFFFDAD6),
  );
}

ThemeData _createTheme({
  required Brightness brightness,
  required Color background,
  required Color searchBackground,
  required Color textColor,
  required Color selectedColor,
  required Color unselectedColor,
  required Color indicatorColor,
}) {
  final textTheme = _buildTextTheme(textColor);
  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    scaffoldBackgroundColor: background,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: selectedColor,
          brightness: brightness,
        ).copyWith(
          surface: background,
          onSurface: textColor,
          primary: selectedColor,
          onPrimary: brightness == Brightness.dark
              ? Colors.black
              : Colors.white,
          outlineVariant: unselectedColor,
        ),
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: background,
      foregroundColor: textColor,
      elevation: 0,
      titleTextStyle: textTheme.headlineMedium,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: searchBackground,
      hintStyle: textTheme.bodyLarge?.copyWith(color: unselectedColor),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: searchBackground,
      labelTextStyle: WidgetStateTextStyle.resolveWith((
        Set<WidgetState> states,
      ) {
        if (states.contains(WidgetState.selected)) {
          return TextStyle(color: selectedColor);
        }
        return TextStyle(color: unselectedColor);
      }),
      iconTheme: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          return IconThemeData(color: selectedColor);
        }
        return IconThemeData(color: unselectedColor);
      }),
      indicatorColor: indicatorColor,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: searchBackground,
      textStyle: textTheme.bodyMedium,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: searchBackground,
      selectedColor: indicatorColor,
      labelStyle: textTheme.labelSmall,
      secondaryLabelStyle: textTheme.labelSmall,
      checkmarkColor: selectedColor,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: searchBackground,
      selectedItemColor: selectedColor,
      unselectedLabelStyle: TextStyle(color: unselectedColor),
      showUnselectedLabels: true,
      unselectedItemColor: unselectedColor,
    ),
  );
}

Color themedScreenBackground(BuildContext context) =>
    Theme.of(context).scaffoldBackgroundColor;

Color themedSearchBarBackground(BuildContext context) =>
    Theme.of(context).inputDecorationTheme.fillColor ?? searchBarBackground;

Color themedIconColor(BuildContext context) =>
    Theme.of(context).colorScheme.onSurface;

Color themedMutedColor(BuildContext context) =>
    Theme.of(context).colorScheme.outlineVariant;
