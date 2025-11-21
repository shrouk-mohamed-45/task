import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:app/core/dependency_injection/service_locator.dart' as di;
import 'app.dart';
import 'bloc_observer.dart';

void main() async{
  Bloc.observer = AppBlocObserver();
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize dependency injection
  await di.init();
  await Supabase.initialize(
      url: 'https://qyoemjiqkijhycnppiow.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InF5b2Vtamlxa2lqaHljbnBwaW93Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjM2MTM1OTIsImV4cCI6MjA3OTE4OTU5Mn0.315a5QYs9bOZPx6X5M4s6he2xvPUpK5Xno5OdO_X-zs',
  );
  runApp(const MyApp());
}