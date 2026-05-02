import 'package:flutter/material.dart';
import 'package:newapp/src/core/color/Appcolors.dart';

class Apptheme {
  static final ThemeData light = ThemeData(
   colorScheme: ColorScheme.light(
      primary: Colors.white,)
   );
  static final ThemeData dark = ThemeData(
   colorScheme: ColorScheme.dark(
      primary: Colors.black,
   )
  );
  
  
}