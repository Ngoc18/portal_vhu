import 'package:flutter/material.dart';
import 'dart:ui';

class AppFonts{
  static const String fontFamily ='Nunito';

  static TextStyle get display_36_bold => TextStyle(
    fontFamily: fontFamily,
    fontSize: 36,
    fontWeight: FontWeight.w700,
    height: 1.5,
    fontStyle: FontStyle.normal
  );

  static TextStyle get fontbnt => TextStyle(
      fontFamily: fontFamily,
      fontSize: 20,
      fontWeight: FontWeight.w700,
      height: 1.5,
      fontStyle: FontStyle.normal

  );
}