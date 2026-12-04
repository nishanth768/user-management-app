import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:user_management_app/providers/user_provider.dart';
import 'package:user_management_app/services/user_api_service.dart';

void main() {
  final samplePayload = [
    {
      'id': 1,
      'name': 'Leanne Graham',
      'email': 'Sincere@april.biz',
      'phone': '1-770-736-8031 x56442',
      'website': 'hildegard.org',
    },
    {
      'id': 2,
      'name': 'Ervin Howell',
      'email': 'Shanna@melissa.tv',
      'phone': '010-692-6593 x09125',
      'website': 'anastasia.net',
    },
  ];

  group('UserProvider', () {
    test('loadUsers populates list and clears error', () async {
      final client = MockClient(
        (_) async => http.Response(jsonEncode(samplePayload), 200),
      );
      final provider = UserProvider(apiService: UserApiService(client: client));

      await provider.loadUsers();

      expect(provider.isLoading, isFalse);
      expect(provider.errorMessage, isNull);
      expect(provider.users, hasLength(2));
      expect(provider.userCountText, '2 users');
    });

    test('loadUsers sets error message when API fails', () async {
      final client = MockClient((_) async => http.Response('Error', 503));
      final provider = UserProvider(apiService: UserApiService(client: client));

      await provider.loadUsers();

      expect(provider.isLoading, isFalse);
      expect(provider.errorMessage, isNotNull);
    });

    test('setSearchQuery filters by name or email', () async {
      final client = MockClient(
        (_) async => http.Response(jsonEncode(samplePayload), 200),
      );
      final provider = UserProvider(apiService: UserApiService(client: client));
      await provider.loadUsers();

      provider.setSearchQuery('lea');
      expect(provider.filteredUsers, hasLength(1));
      expect(provider.filteredUsers.first.name, 'Leanne Graham');
      expect(provider.userCountText, '1 of 2 users');

      provider.setSearchQuery('SHANNA@MELISSA');
      expect(provider.filteredUsers, hasLength(1));
      expect(provider.filteredUsers.first.name, 'Ervin Howell');
    });

    test('createUser prepends new user to list', () async {
      final client = MockClient((request) async {
        if (request.method == 'GET') {
          return http.Response(jsonEncode(samplePayload), 200);
        }
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        return http.Response(
          jsonEncode({
            'id': 11,
            'name': body['name'],
            'email': body['email'],
            'phone': body['phone'],
          }),
          201,
        );
      });

      final provider = UserProvider(apiService: UserApiService(client: client));
      await provider.loadUsers();

      final result = await provider.createUser(
        name: 'Alex Morgan',
        email: 'alex@example.com',
        phone: '98765 43210',
      );

      expect(result, isTrue);
      expect(provider.users, hasLength(3));
      expect(provider.users.first.name, 'Alex Morgan');
      expect(provider.users.first.isNew, isTrue);
    });
  });
}
