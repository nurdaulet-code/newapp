import 'package:flutter/material.dart';
import 'package:newapp/src/features/home/screen/home_screens.dart';

class AppRoutes {
 
  static  String home = '/home';

  static Map<String, WidgetBuilder> routes = {
   
    home: (context) => HomeScreens(),
  };
}