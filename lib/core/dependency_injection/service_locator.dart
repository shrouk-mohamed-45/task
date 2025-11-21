import 'package:app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:get_it/get_it.dart';

import '../../features/settings/presentation/cubit/settings_cubit.dart';

final sl = GetIt.instance;

Future<void> init()async{
  // Cubits
  sl.registerFactory(()=> AuthCubit());
  sl.registerFactory(()=> SettingsCubit());
}