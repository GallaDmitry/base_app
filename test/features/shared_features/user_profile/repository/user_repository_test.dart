import 'package:base_app/api/endpoints.dart';
import 'package:base_app/features/shared_features/user_profile/repository/user_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fake_data.dart';
import '../../../../mocks.dart';

void main() {
  late Dio mockApi;
  late UserRepository userRepository;

  setUp(() {
    mockApi = MockApi();
    userRepository = UserRepository(mockApi);
  });

  group('updateUserInfo', () {
    test('should return true when the API call is successful', () async {
      when(
        () => mockApi.put(
          '${Endpoints.user}/1',
          data: any(named: 'data'),
        ),
      ).thenAnswer(
        (_) async => fakeResponse({'success': true}),
      );

      final result = await userRepository.updateUserInfo(
          id: 1, email: 'test@test.it', username: 'test');

      expect(result, true);
      verify(
        () => mockApi.put(
           '${Endpoints.user}/1',
          data: any(named: 'data'),
        ),
      ).called(1);
    });

    test('should return false when the API call is unsuccessful', () async {
      when(
        () => mockApi.put(
           '${Endpoints.user}/1',
          data: any(named: 'data'),
        ),
      ).thenAnswer(
        (_) async => fakeResponse(null),
      );

      final result = await userRepository.updateUserInfo(
          id: 1, email: 'test@test.it', username: 'test');

      expect(result, false);
      verify(
        () => mockApi.put(
           '${Endpoints.user}/1',
          data: any(named: 'data'),
        ),
      ).called(1);
    });
  });

  group('deleteUserProfile', () {
    test('should return true when the API call is successful', () async {
      when(
        () => mockApi.delete(
           '${Endpoints.user}/1',
          data: any(named: 'data'),
        ),
      ).thenAnswer(
        (_) async => fakeResponse({'success': true}),
      );

      final result = await userRepository.deleteUserProfile(id: 1);

      expect(result, true);
      verify(
        () => mockApi.delete(
           '${Endpoints.user}/1',
          data: any(named: 'data'),
        ),
      ).called(1);
    });

    test('should return false when the API call is unsuccessful', () async {
      when(
        () => mockApi.delete(
           '${Endpoints.user}/1',
          data: any(named: 'data'),
        ),
      ).thenAnswer(
        (_) async => fakeResponse(null),
      );

      final result = await userRepository.deleteUserProfile(id: 1);

      expect(result, false);
      verify(
        () => mockApi.delete(
           '${Endpoints.user}/1',
          data: any(named: 'data'),
        ),
      ).called(1);
    });
  });

  group('changePassword', () {
    test('should return true when the API call is successful', () async {
      when(
        () => mockApi.post(
           Endpoints.changePassword,
          data: any(named: 'data'),
        ),
      ).thenAnswer(
        (_) async => Response(
          data: successfulUserResponse,
          requestOptions: RequestOptions(path: Endpoints.register),
        ),
      );

      final result = await userRepository.changePassword(
        password: 'password',
        confirmPassword: 'password',
      );

      expect(result, true);
      verify(
        () => mockApi.post(
           Endpoints.changePassword,
          data: any(named: 'data'),
        ),
      ).called(1);
    });

    test('should return false when the API call is unsuccessful', () async {
      when(
        () => mockApi.post(
           Endpoints.changePassword,
          data: any(named: 'data'),
        ),
      ).thenAnswer(
        (_) async => Response(
          data: {'success': false},
          requestOptions: RequestOptions(path: Endpoints.register),
        ),
      );

      final result = await userRepository.changePassword(
        password: 'password',
        confirmPassword: 'password',
      );

      expect(result, false);
      verify(
        () => mockApi.post(
           Endpoints.changePassword,
          data: any(named: 'data'),
        ),
      ).called(1);
    });
  });

  group('logout', () {
    test('should return true when the API call is successful', () async {
      when(
        () => mockApi.get( Endpoints.logout),
      ).thenAnswer(
        (_) async => Response(
          data: successfulUserResponse,
          requestOptions: RequestOptions(path: Endpoints.register),
        ),
      );

      final result = await userRepository.logout();

      expect(result, true);
      verify(
        () => mockApi.get( Endpoints.logout),
      ).called(1);
    });

    test('should return false when the API call is unsuccessful', () async {
      when(
        () => mockApi.get( Endpoints.logout),
      ).thenAnswer(
        (_) async => Response(
          data: {'success': false},
          requestOptions: RequestOptions(path:Endpoints.register),
        ),
      );

      final result = await userRepository.logout();

      expect(result, false);
      verify(
        () => mockApi.get( Endpoints.logout),
      ).called(1);
    });
  });
}
