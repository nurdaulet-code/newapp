import 'package:flutter/material.dart';
import 'package:newapp/src/features/settings/screen/accauntscreen.dart';
import 'package:newapp/src/features/settings/screen/settingscreens.dart';

class SettingsRouter {
  static const String settings = '/settings';
  static const String account = '/settings/account';

  static Route<dynamic> onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case settings:
        return MaterialPageRoute(
          builder: (_) =>  SettingsScreen(),
        );
      case account:
        return MaterialPageRoute(
          builder: (_) =>  AccountScreen(),
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>  Scaffold(
            body: Center(
              child: Text("Page not found"),
            ),
          ),
        );
    }
  }
}