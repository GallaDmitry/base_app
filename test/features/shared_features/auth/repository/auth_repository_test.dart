import 'package:base_app/api/endpoints.dart';
import 'package:base_app/features/shared_features/auth/repository/auth_repository.dart';
import 'package:base_app/shared_models/app_user.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fake_data.dart';
import '../../../../mocks.dart';

void main() {
  late Dio mockApi;
  late AuthRepository authRepository;

  setUp(() {
    mockApi = MockApi();
    authRepository = AuthRepository(mockApi);
  });

  group('AuthRepository', () {
    group('register', () {
      test('should return an AppUser when the API call is successful',
          () async {
        when(
          () => mockApi.post(
            Endpoints.register,
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: successfulUserResponse,
            requestOptions: RequestOptions(path: Endpoints.register),
          ),
        );

        final result = await authRepository.register(
          email: 'test@test.it',
          username: 'test',
          password: 'password',
          confirmPassword: 'password',
        );

        expect(result, AppUser.fromJson(successfulUserResponse['user']));
        verify(
          () => mockApi.post(
            Endpoints.register,
            data: any(named: 'data'),
          ),
        ).called(1);
      });

      test('should return null when the API call is unsuccessful', () async {
        when(
          () => mockApi.post(
            Endpoints.register,
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {'success': false},
            requestOptions: RequestOptions(path: Endpoints.register),
          ),
        );

        final result = await authRepository.register(
          email: 'test@test.it',
          username: 'test',
          password: 'password',
          confirmPassword: 'password',
        );

        expect(result, null);
        verify(
          () => mockApi.post(
            Endpoints.register,
            data: any(named: 'data'),
          ),
        ).called(1);
      });
    });

    ////////
    group('login', () {
      test('should return an AppUser when the API call is successful',
          () async {
        when(
          () => mockApi.post(
            Endpoints.login,
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: successfulUserResponse,
            requestOptions: RequestOptions(path: Endpoints.register),
          ),
        );

        final result = await authRepository.login(
          email: 'test@test.it',
          password: 'password',
          remember: true,
        );

        expect(result, AppUser.fromJson(successfulUserResponse['user']));
        verify(
          () => mockApi.post(
            Endpoints.login,
            data: any(named: 'data'),
          ),
        ).called(1);
      });

      test('should return null when the API call is unsuccessful', () async {
        when(
          () => mockApi.post(
            Endpoints.login,
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {'success': false},
            requestOptions: RequestOptions(path: Endpoints.register),
          ),
        );

        final result = await authRepository.login(
          email: 'test@test.it',
          password: 'password',
          remember: true,
        );

        expect(result, null);
        verify(
          () => mockApi.post(
            Endpoints.login,
            data: any(named: 'data'),
          ),
        ).called(1);
      });
    });

    ////////
    group('currentUser', () {
      test('should return an AppUser when the API call is successful',
          () async {
        when(
          () => mockApi.post(
            Endpoints.loginRemember,
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: successfulUserResponse,
            requestOptions: RequestOptions(path: Endpoints.register),
          ),
        );

        final result = await authRepository.currentUser('token');

        expect(result, AppUser.fromJson(successfulUserResponse['user']));
        verify(
          () => mockApi.post(
            Endpoints.loginRemember,
            data: any(named: 'data'),
          ),
        ).called(1);
      });

      test('should return null when the API call is unsuccessful', () async {
        when(
          () => mockApi.post(
            Endpoints.loginRemember,
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {'success': false},
            requestOptions: RequestOptions(path: Endpoints.register),
          ),
        );

        final result = await authRepository.currentUser('token');

        expect(result, null);
        verify(
          () => mockApi.post(
            Endpoints.loginRemember,
            data: any(named: 'data'),
          ),
        ).called(1);
      });
    });

    ////////
    group('resetPassword', () {
      test('should return true when the API call is successful', () async {
        when(
          () => mockApi.post(
            Endpoints.resetPassword,
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: successfulUserResponse,
            requestOptions: RequestOptions(path: Endpoints.register),
          ),
        );

        final result =
            await authRepository.resetPassword(email: 'test@test.it');

        expect(result, true);
        verify(
          () => mockApi.post(
            Endpoints.resetPassword,
            data: any(named: 'data'),
          ),
        ).called(1);
      });

      test('should return false when the API call is unsuccessful', () async {
        when(
          () => mockApi.post(
            Endpoints.resetPassword,
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {'success': false},
            requestOptions: RequestOptions(path: Endpoints.register),
          ),
        );

        final result =
            await authRepository.resetPassword(email: 'test@test.it');

        expect(result, false);
        verify(
          () => mockApi.post(
            Endpoints.resetPassword,
            data: any(named: 'data'),
          ),
        ).called(1);
      });
    });
  });
}
