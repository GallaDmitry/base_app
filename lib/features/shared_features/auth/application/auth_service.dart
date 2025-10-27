
import 'package:base_app/features/shared_features/auth/presentation/controller/user_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_service.g.dart';

@riverpod
bool isLoggedIn(IsLoggedInRef ref) {
  final user = ref.watch(userControllerProvider);

  return user != null && !user.isGuest;
}