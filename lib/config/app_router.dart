import 'package:app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:app/features/home/presentation/pages/home_screen.dart';
import 'package:app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:app/features/settings/presentation/pages/settings_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/dependency_injection/service_locator.dart';
import '../features/auth/presentation/pages/login_screen.dart';
import '../features/layout/layout_screen.dart';

class Routes{
  static const String loginScreen = '/login_screen';
  static const String homeScreen = '/home_screen';
  static const String settingsScreen = '/settings_screen';
  static const String layoutScreen = '/layout_screen';

}
class AppRoutes{

  static Route? onGenerateRoutes(RouteSettings routeSettings) {

    switch(routeSettings.name){
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => sl<AuthCubit>(),
            child: const LoginScreen(),
          ),
        );

      case Routes.homeScreen:
        final args = routeSettings.arguments as String?; //URL
        return MaterialPageRoute(
            builder: (context) =>  HomeScreen(url: args ??'',));
      case Routes.settingsScreen:
        return MaterialPageRoute(
            builder: (context) => const SettingsScreen());
      case Routes.layoutScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                create: (_)=>sl<SettingsCubit>()..loadSavedUrl(),
                child: const LayoutScreen()));
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Page not found')),
          ),
        );
    }
  }
}