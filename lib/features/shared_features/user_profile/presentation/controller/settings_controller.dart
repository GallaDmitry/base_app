import 'package:base_app/shared_models/app_settings.dart';
import 'package:base_app/shared_repository/local_storage_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_controller.g.dart';

@Riverpod(keepAlive: true)
class SettingsController extends _$SettingsController {
  @override
  AppSettings build() {
    ref.listenSelf(
      (_, next) {
        ref
            .read(localStorageRepositoryProvider)
            .requireValue
            .saveWithKey(LocalStorageRepository.settingsKey, next.toJson());
      },

      /// Save settings to local storage when they change
    );

    return ref.read(savedSettingsProvider).requireValue;
  }

  setState(AppSettings settings) => state = settings;
}

@riverpod
Future<AppSettings> savedSettings(SavedSettingsRef ref) async {
  final localStorageRepository =
      ref.read(localStorageRepositoryProvider).requireValue;
  final settings =
      await localStorageRepository.getWithKey(LocalStorageRepository.settingsKey);
  if (settings == null) {
    return const AppSettings();
  } else {
    return AppSettings.fromJson(settings);
  }
}
