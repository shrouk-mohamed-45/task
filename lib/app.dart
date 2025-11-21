
import 'package:app/core/local_db/saved_token.dart';
import 'package:app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'config/app_router.dart';
import 'core/dependency_injection/service_locator.dart';
import 'features/auth/presentation/pages/login_screen.dart';

class MyApp extends StatelessWidget {
  final String? initialRoute;

  const MyApp({super.key,this.initialRoute});
  Future<String> _determineInitialRoute() async {
    try{
      final token = await SavedToken.getToken();
      print(token);
      return (token != null && token.isNotEmpty)
          ? Routes.layoutScreen
          : Routes.loginScreen;
    }catch(e){
      return Routes.loginScreen;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
        future: _determineInitialRoute(),
    builder: (context, snapshot) {
      if (!snapshot.hasData) {
        return const SizedBox();
      }
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        onGenerateRoute: AppRoutes.onGenerateRoutes,
        initialRoute: snapshot.data!,
      );
    }
    );
  }
}

