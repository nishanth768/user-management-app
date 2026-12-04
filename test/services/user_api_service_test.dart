import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:user_management_app/services/user_api_service.dart';

void main() {
  group('UserApiService', () {
    test('fetchUsers returns list on HTTP 200', () async {
      final client = MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/users');
        return http.Response(
          jsonEncode([
            {
              'id': 1,
              'name': 'Leanne Graham',
              'email': 'Sincere@april.biz',
              'phone': '1-770-736-8031 x56442',
              'website': 'hildegard.org',
            },
          ]),
          200,
        );
      });

      final service = UserApiService(client: client);
      final users = await service.fetchUsers();

      expect(users, hasLength(1));
      expect(users.first.name, 'Leanne Graham');
    });

    test('fetchUsers throws exception on non-200 status', () async {
      final client = MockClient((_) async => http.Response('Error', 500));
      final service = UserApiService(client: client);

      expect(() => service.fetchUsers(), throwsException);
    });

    test('fetchUserById returns user on HTTP 200', () async {
      final client = MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/users/1');
        return http.Response(
          jsonEncode({
            'id': 1,
            'name': 'Leanne Graham',
            'email': 'Sincere@april.biz',
          }),
          200,
        );
      });

      final service = UserApiService(client: client);
      final user = await service.fetchUserById(1);

      expect(user.id, 1);
      expect(user.name, 'Leanne Graham');
    });

    test('addUser sends POST payload and returns created user', () async {
      final client = MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.url.path, '/users');
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        expect(body['name'], 'Alex Morgan');
        expect(body['email'], 'alex@example.com');
        expect(body['phone'], '98765 43210');

        return http.Response(
          jsonEncode({
            'id': 11,
            'name': 'Alex Morgan',
            'email': 'alex@example.com',
            'phone': '98765 43210',
          }),
          201,
        );
      });

      final service = UserApiService(client: client);
      final created = await service.addUser(
        name: 'Alex Morgan',
        email: 'alex@example.com',
        phone: '98765 43210',
      );

      expect(created.id, 11);
      expect(created.name, 'Alex Morgan');
      expect(created.isNew, isTrue);
    });
  });
}
