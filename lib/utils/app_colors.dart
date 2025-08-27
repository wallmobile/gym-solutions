import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/main_common.dart';

import '../network/network_manager.dart';
import '../theme/theme_changer.dart';
import 'app_string.dart';

class AppColors {
  AppColors._();

  static final _instance = AppColors._();

  static AppColors get instance => _instance;

  final themeChanger = Provider.of<ThemeChanger>(navigatorKey.currentContext!);

  static getColors(String packageName) {
    switch (packageName) {

      case AppString.proUltimateGymPackageName:
        setColorsForProUltimateGym();
        break;
        case AppString.universalPackageName:
        setColorsForUniversal();
        break;
      default:
        setColorsForProUltimateGym();
        break;
    }
  }

  // ----------------------------- Color Initialized -----------------------------------
  static MaterialColor primaryLightColor = const MaterialColor(
    0xFF1C95EC,
    <int, Color>{
      50: Color(0xFF1C95EC),
      100: Color(0xFF1C95EC),
      200: Color(0xFF1C95EC),
      300: Color(0xFF1C95EC),
      400: Color(0xFF1C95EC),
      500: Color(0xFF1C95EC),
      600: Color(0xFF1C95EC),
      700: Color(0xFF1C95EC),
      800: Color(0xFF1C95EC),
      900: Color(0xFF1C95EC),
    },
  );

  static MaterialColor secondaryColor = const MaterialColor(
    0xFF025ECD,
    <int, Color>{
      50: Color(0xff025ECD),
      100: Color(0xff025ECD),
      200: Color(0xff025ECD),
      300: Color(0xff025ECD),
      400: Color(0xff025ECD),
      500: Color(0xff025ECD),
      600: Color(0xff025ECD),
      700: Color(0xff025ECD),
      800: Color(0xff025ECD),
      900: Color(0xff025ECD),
    },
  );

  // static const Color secondaryColor =  ;

  static MaterialColor primaryDarkColor = const MaterialColor(
    0xff010a1e,
    <int, Color>{
      50: Color(0xff010a1e),
      100: Color(0xff010a1e),
      200: Color(0xff010a1e),
      300: Color(0xff010a1e),
      400: Color(0xff010a1e),
      500: Color(0xff010a1e),
      600: Color(0xff010a1e),
      700: Color(0xff010a1e),
      800: Color(0xff010a1e),
      900: Color(0xff010a1e),
    },
  );

  static Color secondaryDarkColor = const Color(
      0xff141414); // Card color & material Color

  static Color primaryLightSoftColor = primaryLightColor[300]!; // For Shimmer Effect
  static Color primaryLightMintColor = primaryLightColor[200]!; // For Shimmer Effect

  static Color shimmerDarkColor = const Color(0xffd7d7d7);
  static Color shimmerLightColor = const Color(0xffeaeaea);

  static Color primaryDarkSoftColor = primaryDarkColor[300]!;
  static Color primaryDarkMintColor = primaryDarkColor[200]!;

  static Color scaffoldColor = const Color(0xffF3F7F8);

  Color get antiScaffoldColor {
    return themeChanger.themeMode == ThemeMode.light ? Colors.black87 : Colors
        .white;
  }

  Color get menuIconColor {
    if (appConfig!.packageName == AppString.betrFitPackageName) {
      return Color(0xFFA5A5A5);
    }
    return themeChanger.themeMode == ThemeMode.light ? Colors.black87 : Colors
        .white;
  }

  Color get textColor {
    return themeChanger.themeMode == ThemeMode.light ? Colors.black87 : Colors
        .white;
  }

  Color get shadowColor {
    return themeChanger.themeMode == ThemeMode.light
        ? Colors.black12
        : Colors.white12;
  }

  Color get labelColor {
    return themeChanger.themeMode == ThemeMode.light
        ? Color(0x66191919)
        : Colors.white70;
  }

  Color get trackColor {
    return themeChanger.themeMode == ThemeMode.light
        ? const Color(0xffF6F6F6)
        : Color(0x753B3737);
  }

  Color get buttonColor {
    return themeChanger.themeMode == ThemeMode.light
        ? Color(0xff025ECD)
        : Colors.white;
  }

  Color get tabBackgroundColor {
    return themeChanger.themeMode == ThemeMode.light
        ? const Color(0xffF6F6F6)
        : Colors.white12;
  }

  Color get offerTileBack {
    return themeChanger.themeMode == ThemeMode.light
        ? Colors.grey.shade200
        : shadowColor.withValues(alpha: .05);
  }

  Color get lightBackgroundColor {
    return themeChanger.themeMode == ThemeMode.light
        ? const Color(0xFFFCFCFC)
        : const Color(0xFF13161E);
  }

  Color get whiteBlack {
    return themeChanger.themeMode == ThemeMode.light
        ? CupertinoColors.white
        : CupertinoColors.black;
  }

  Color get scaffoldBack {
    return themeChanger.themeMode == ThemeMode.light
        ? Colors.white
        : primaryDarkColor;
  }

  Color get offersBack {
    return themeChanger.themeMode == ThemeMode.light ? Colors.white.withValues(
        alpha: .97) : primaryDarkColor;
  }

  Color get textFieldCursorColor {
    return themeChanger.themeMode == ThemeMode.light
        ? CupertinoColors.white
        : CupertinoColors.black;
  }

  Color get redWithTheme {
    return themeChanger.themeMode == ThemeMode.light ? redCherry.withValues(
        alpha: .5) : const Color(0xFFfcedec);
  }

  static const Color whiteColor = CupertinoColors.white;
  static Color dayColor = Colors.black;
  static Color backColor = CupertinoColors.white;
  static Color blackColor = Colors.black87;
  static Color blueHoverColor = const Color(0xff031233);
  static Color blueDateColor = const Color(0xff1C95EC);
  static Color greyBorderColor = const Color(0xff696969);
  static Color blueDarkColor = const Color(0xff020d25);
  static Color greenColor = const Color(0xff159811);
  static Color greenShadowColor = const Color(0xff19de14);
  static Color greenProgressColor = const Color(0xfff46dd11);
  static Color blueProgressColor = const Color(0xFF0B98FC);
  static Color greenBorderColor = const Color(0xffcaf8c9);
  static Color greyColor = const Color(0xff565656);
  static Color brownColor = const Color(0xffCD7F32);
  static Color greyBlurColor = const Color(0xffd0cdcd);
  static Color hintLabelTextColor = const Color(0xffc2c3c4);
  static Color subtitleHintLabelColor = const Color(0xffdcddde);
  static Color dividerColor = const Color(0xffeeeeef);
  static Color borderColor = const Color(0xffeeeeef);
  static Color borderBlurColor = const Color(0x0ffcecec);
  static Color textFormFieldBorderColor = const Color(0xffF2F2F2);
  static Color redColor = const Color(0xFFE21221);
  static Color redBlurColor = const Color(0xFFF69AA0);
  static Color redBlur2Color = const Color(0xFFFF3C3C);
  static Color textFormFieldFill4Color = const Color(0xffededfc);
  static Color orangeBlurColor = const Color(0xFFFFC6A3);
  static Color greenAccentColor = Colors.lightGreenAccent;
  static Color deepPurpleAccent = Colors.deepPurpleAccent;
  static Color orangeColor = CupertinoColors.activeOrange;
  static Color yellowColor = const Color(0xffFBE30B);

  static Color offerCardDarkBlueColor = const Color(0xFF003C6F);
  static Color offerCardLightBlueColor = const Color(0xFF1c95ec);
  static Color offerCardGradientBlueColor = const Color(0xFF025ECD);


  static Color blueDartColor = const Color(0xff1F4173);
  static Divider divider = Divider(color: dividerColor, height: 1);
  static Color redCherry = const Color(0xffB60000);
  static Color redAccent = const Color(0xffFF4848);



  static void setColorsForYDLNew() {
    primaryLightColor = const MaterialColor(
      0xFF1C95EC,
      <int, Color>{
        50: Color(0xFF1C95EC),
        100: Color(0xFF1C95EC),
        200: Color(0xFF1C95EC),
        300: Color(0xFF1C95EC),
        400: Color(0xFF1C95EC),
        500: Color(0xFF1C95EC),
        600: Color(0xFF1C95EC),
        700: Color(0xFF1C95EC),
        800: Color(0xFF1C95EC),
        900: Color(0xFF1C95EC),
      },
    );

    secondaryColor = const MaterialColor(
      0xffd5ae30,
      <int, Color>{
        50: Color(0xFF1C95EC),
        100: Color(0xFF1C95EC),
        200: Color(0xFF1C95EC),
        300: Color(0xFF1C95EC),
        400: Color(0xFF1C95EC),
        500: Color(0xFF1C95EC),
        600: Color(0xFF1C95EC),
        700: Color(0xFF1C95EC),
        800: Color(0xFF1C95EC),
        900: Color(0xFF1C95EC),
      },
    );

    primaryDarkColor = const MaterialColor(
      0xff010a1e,
      <int, Color>{
        50: Color(0xff010a1e),
        100: Color(0xff010a1e),
        200: Color(0xff010a1e),
        300: Color(0xff010a1e),
        400: Color(0xff010a1e),
        500: Color(0xff010a1e),
        600: Color(0xff010a1e),
        700: Color(0xff010a1e),
        800: Color(0xff010a1e),
        900: Color(0xff010a1e),
      },
    );

    primaryLightSoftColor = const Color(0xFF1C95EC);
    primaryLightMintColor = const Color(0xffffffff);
    dayColor = const Color(0xffffffff);
    backColor = Colors.grey.shade600;
  }


  static void setColorsForUniversal() {
    AppColors.primaryLightColor = const MaterialColor(0xff095e9c, <int, Color>{
      50: Color(0xff095e9c),
      100: Color(0xff095e9c),
      200: Color(0xff095e9c),
      300: Color(0xff095e9c),
      400: Color(0xff095e9c),
      500: Color(0xff095e9c),
      600: Color(0xff095e9c),
      700: Color(0xff095e9c),
      800: Color(0xff095e9c),
      900: Color(0xff095e9c),
    });

    AppColors.secondaryColor = const MaterialColor(0xff095e9c, <int, Color>{
      50: Color(0xff095e9c),
      100: Color(0xff095e9c),
      200: Color(0xff095e9c),
      300: Color(0xff095e9c),
      400: Color(0xff095e9c),
      500: Color(0xff095e9c),
      600: Color(0xff095e9c),
      700: Color(0xff095e9c),
      800: Color(0xff095e9c),
      900: Color(0xff095e9c),
    });

    AppColors.primaryDarkColor = const MaterialColor(0xff095e9c, <int, Color>{
      50: Color(0xff095e9c),
      100: Color(0xff095e9c),
      200: Color(0xff095e9c),
      300: Color(0xff095e9c),
      400: Color(0xff095e9c),
      500: Color(0xff095e9c),
      600: Color(0xff095e9c),
      700: Color(0xff095e9c),
      800: Color(0xff095e9c),
      900: Color(0xff095e9c),
    });

    AppColors.primaryLightSoftColor = const Color(0xff62bae0);
    AppColors.primaryLightMintColor = const Color(0xffffffff);
    dayColor = const Color(0xffffffff);
    backColor = Colors.grey.shade600;
  }

  static void setColorsForProUltimateGym() {
    AppColors.primaryLightColor = const MaterialColor(0xffff1d33, <int, Color>{
      50: Color(0xffff1d33),
      100: Color(0xffff1d33),
      200: Color(0xffff1d33),
      300: Color(0xffff1d33),
      400: Color(0xffff1d33),
      500: Color(0xffff1d33),
      600: Color(0xffff1d33),
      700: Color(0xffff1d33),
      800: Color(0xffff1d33),
      900: Color(0xffff1d33),
    });

    AppColors.secondaryColor = const MaterialColor(0xffB60000, <int, Color>{
      50: Color(0xffB60000),
      100: Color(0xffB60000),
      200: Color(0xffB60000),
      300: Color(0xffB60000),
      400: Color(0xffB60000),
      500: Color(0xffB60000),
      600: Color(0xffB60000),
      700: Color(0xffB60000),
      800: Color(0xffB60000),
      900: Color(0xffB60000),
    });

    AppColors.primaryDarkColor = const MaterialColor(0xFF000000, <int, Color>{
      50: Color(0xFF000000),
      100: Color(0xFF000000),
      200: Color(0xFF000000),
      300: Color(0xFF000000),
      400: Color(0xFF000000),
      500: Color(0xFF000000),
      600: Color(0xFF000000),
      700: Color(0xFF000000),
      800: Color(0xFF000000),
      900: Color(0xFF000000),
    });

    AppColors.primaryLightSoftColor = const Color(0xff191919);
    AppColors.primaryLightMintColor = const Color(0xffffffff);
    dayColor = const Color(0xffffffff);
    backColor = Colors.grey.shade600;
  }


  static void setColorsForPt4ufit() {
    AppColors.primaryLightColor = const MaterialColor(0xff13566a, <int, Color>{
      50: Color(0xff913566a),
      100: Color(0xff13566a),
      200: Color(0xff13566a),
      300: Color(0xff13566a),
      400: Color(0xff13566a),
      500: Color(0xff13566a),
      600: Color(0xff13566a),
      700: Color(0xff13566a),
      800: Color(0xff13566a),
      900: Color(0xff13566a),
    });

    AppColors.secondaryColor = const MaterialColor(0xff13566a, <int, Color>{
      50: Color(0xff913566a),
      100: Color(0xff13566a),
      200: Color(0xff13566a),
      300: Color(0xff13566a),
      400: Color(0xff13566a),
      500: Color(0xff13566a),
      600: Color(0xff13566a),
      700: Color(0xff13566a),
      800: Color(0xff13566a),
      900: Color(0xff13566a),
    });

    AppColors.primaryDarkColor = const MaterialColor(0xFF000000, <int, Color>{
      50: Color(0xFF000000),
      100: Color(0xFF000000),
      200: Color(0xFF000000),
      300: Color(0xFF000000),
      400: Color(0xFF000000),
      500: Color(0xFF000000),
      600: Color(0xFF000000),
      700: Color(0xFF000000),
      800: Color(0xFF000000),
      900: Color(0xFF000000),
    });

    AppColors.primaryLightSoftColor = const Color(0xff13566a);
    AppColors.primaryLightMintColor = const Color(0xffffffff);
    dayColor = const Color(0xffffffff);
    backColor = Colors.grey.shade600;
  }

  static void setColorsForCtrlAltHeal() {
    AppColors.primaryLightColor = const MaterialColor(0xffffac66, <int, Color>{
      50: Color(0xffffac66),
      100: Color(0xffffac66),
      200: Color(0xffffac66),
      300: Color(0xffffac66),
      400: Color(0xffffac66),
      500: Color(0xffffac66),
      600: Color(0xffffac66),
      700: Color(0xffffac66),
      800: Color(0xffffac66),
      900: Color(0xffffac66),
    });

    AppColors.secondaryColor = const MaterialColor(0xffffac66, <int, Color>{
      50: Color(0xffffac66),
      100: Color(0xffffac66),
      200: Color(0xffffac66),
      300: Color(0xffffac66),
      400: Color(0xffffac66),
      500: Color(0xffffac66),
      600: Color(0xffffac66),
      700: Color(0xffffac66),
      800: Color(0xffffac66),
      900: Color(0xffffac66),
    });

    AppColors.primaryDarkColor = const MaterialColor(0xff000000, <int, Color>{
      50: Color(0xFF000000),
      100: Color(0xFF000000),
      200: Color(0xFF000000),
      300: Color(0xFF000000),
      400: Color(0xFF000000),
      500: Color(0xFF000000),
      600: Color(0xFF000000),
      700: Color(0xFF000000),
      800: Color(0xFF000000),
      900: Color(0xFF000000),
    });
    AppColors.primaryLightSoftColor = const Color(0xffffac66);
    AppColors.primaryLightMintColor = const Color(0xffffffff);
    dayColor = const Color(0xffffffff);
    backColor = Colors.grey.shade600;
  }
}