import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:newapp/src/core/router/app_routes.dart';
import 'package:newapp/src/core/router/settings_ruter.dart';
import 'package:newapp/src/core/theme/AppTheme.dart';
import 'package:newapp/src/features/home/cubit/home_cubit.dart';
import 'package:newapp/src/features/home/screen/main_screens.dart';
import 'package:newapp/src/features/Auth/screen/authscreens.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>(
          create: (context) => HomeCubit(),
        ),
      ],
      child:  MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final box = GetStorage();
    final isLogged = box.read('isLogged') ?? false;

    return MaterialApp(
      routes: AppRoutes.routes,
      debugShowCheckedModeBanner: false,
      theme: Apptheme.light,
      darkTheme: Apptheme.dark,
      themeMode: ThemeMode.light,
      onGenerateRoute: (settings) {
        if (settings.name != null &&
            settings.name!.startsWith('/settings')) {
          return SettingsRouter.onGenerateRoute(settings);
        }
        return null;
      },
      home: isLogged ? MainScreen() : Authscreens(),
    );
  }
}