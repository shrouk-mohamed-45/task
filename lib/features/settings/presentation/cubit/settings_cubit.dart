import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/local_db/saved_url.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<String> {
  SettingsCubit() : super('');

  Future<void> loadSavedUrl() async {
    final savedUrl = await SavedUrl.getUrl();
    if (savedUrl != null && savedUrl.isNotEmpty) {
      emit(savedUrl);
    }
  }

  Future<void> setUrl(String url)async {
    await SavedUrl.saveUrl(url);
    emit(url);
  }
}
