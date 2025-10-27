import 'package:base_app/shared_models/app_user.dart';
import 'package:dio/dio.dart';

Response fakeResponse(Map<String, dynamic>? data) => Response(
      requestOptions: RequestOptions(path: ''),
      data: data,
    );

const Map<String, dynamic> successfulUserResponse = {
  'success': true,
  'user': {
    'id': 1,
    'email': 'test@test.it',
    'name': 'test',
    'username': 'test',
    'personal_access_token': 'token'
  }
};

final AppUser fakeUser = AppUser.fromJson(successfulUserResponse['user']);
