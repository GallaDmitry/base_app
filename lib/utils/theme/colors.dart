import 'package:flutter/material.dart';
import '../helpers/create_material_colors.dart';

class AppColors {
  //MAIN
  static MaterialColor primaryLight =
      createMaterialColor(const Color(0xff4CAF50));
  static MaterialColor primaryDark =
      createMaterialColor(const Color(0xff66BB6A));
  static MaterialColor secondaryLight =
      createMaterialColor(const Color(0xffFF7043));
  static Color onSecondaryLight = const Color(0x80000000);
  static MaterialColor secondaryDark =
      createMaterialColor(const Color(0xffFF8A65));
  static Color tertiaryLight = const Color(0x0d000000);
  static Color tertiaryDark = const Color(0x0d000000);//ADD/

  static Color backgroundLight = const Color(0xffF0ECE2);
  static Color backgroundDark = const Color(0xff121212);

  //TEXT COLORS
  static Color textNormalLight = const Color(0xff000000);
  static Color textNormalDark = const Color(0xfff7f7f7);
  static Color textAccentLight = const Color(0xff9c9c9c);
  static Color textAccentDark = const Color(0xff9c9c9c);
  static Color textError = const Color(0xffFF2315);

  //CONTAINERS
  static Color primaryContainerLight = const Color(0xffffffff);
  static Color primaryContainerDark = const Color(0xff171717);

  static Color secondaryContainerLight = const Color(0xffd5d5d5);
  static Color secondaryContainerDark = const Color(0xff2d2d2d);

  static Color tertiaryContainerLight = const Color(0xffE9E9E9);
  static Color tertiaryContainerDark = const Color(0xff2d2d2d);

  //OTHER
  static Color menuBgLight = const Color(0x99F5F5F5);
  static Color menuBgDark = const Color(0xffffffff); //ADD
  static Color bottomSheetBgLight = const Color(0xccffffff);
  static Color bottomSheetBgDark = const Color(0xff000000); //ADD
  static Color popoverBgLight = const Color(0x99f5f5f5);
  static Color popoverBgDark = const Color(0xff000000); //ADD
}
