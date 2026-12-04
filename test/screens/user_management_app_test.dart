import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:user_management_app/main.dart';
import 'package:user_management_app/services/user_api_service.dart';

void main() {
  final mockUsers = [
    {
      'id': 1,
      'name': 'Leanne Graham',
      'email': 'Sincere@april.biz',
      'phone': '1-770-736-8031 x56442',
      'website': 'hildegard.org',
      'address': {
        'street': 'Kulas Light',
        'suite': 'Apt. 556',
        'city': 'Gwenborough',
        'zipcode': '92998-3874',
      },
    },
    {
      'id': 2,
      'name': 'Ervin Howell',
      'email': 'Shanna@melissa.tv',
      'phone': '010-692-6593 x09125',
      'website': 'anastasia.net',
      'address': {
        'street': 'Victor Plains',
        'suite': 'Suite 879',
        'city': 'Wisokyburgh',
        'zipcode': '90566-7771',
      },
    },
  ];

  testWidgets('full user flow works across all screens and states',
      (WidgetTester tester) async {
    var shouldFailNextGet = true;
    final completer = Completer<http.Response>();

    final client = MockClient((request) async {
      if (request.method == 'GET') {
        if (shouldFailNextGet) {
          return completer.future;
        }
        return http.Response(jsonEncode(mockUsers), 200);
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

    await tester.pumpWidget(
      UserManagementApp(apiService: UserApiService(client: client)),
    );
    await tester.pump();

    expect(find.text('Users'), findsOneWidget);
    expect(find.text('Loading users...'), findsOneWidget);

    shouldFailNextGet = false;
    completer.complete(http.Response('Server Error', 500));
    await tester.pumpAndSettle();

    expect(find.text('Could not load users'), findsWidgets);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('2 users'), findsOneWidget);
    expect(find.text('Leanne Graham'), findsOneWidget);
    expect(find.text('Ervin Howell'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'lea');
    await tester.pump();

    expect(find.text('1 of 2 users'), findsOneWidget);
    expect(find.text('Leanne Graham'), findsOneWidget);
    expect(find.text('Ervin Howell'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzzz');
    await tester.pump();

    expect(find.text('No users found'), findsOneWidget);
    expect(find.text('Try a different name or email.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '');
    await tester.pump();

    await tester.tap(find.text('Leanne Graham'));
    await tester.pumpAndSettle();

    expect(find.text('1-770-736-8031 x56442'), findsOneWidget);
    expect(find.text('hildegard.org'), findsOneWidget);
    expect(
      find.text('Kulas Light, Apt. 556, Gwenborough, 92998-3874'),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add user'));
    await tester.pumpAndSettle();

    expect(
      find.text('Fill in the details to create a new user.'),
      findsOneWidget,
    );

    await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'alex@');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add user'));
    await tester.pump();

    expect(find.text('Enter your name'), findsOneWidget);
    expect(find.text('Enter a valid email address'), findsOneWidget);
    expect(find.text('Enter your phone number'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone number'),
      '12345',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add user'));
    await tester.pump();

    expect(find.text('Enter a valid phone number'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Name'),
      'Alex Morgan',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'alex@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone number'),
      '98765 43210',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add user'));
    await tester.pumpAndSettle();

    expect(find.text('3 users'), findsOneWidget);
    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
    expect(find.text('User added successfully'), findsOneWidget);
  });

  testWidgets('renders without overflow on narrow screens and large text scale',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final completer = Completer<http.Response>();
    final client = MockClient((request) async {
      if (request.method == 'GET') {
        return completer.future;
      }
      return http.Response(
        jsonEncode({
          'id': 11,
          'name': 'Alexandria Longname-Morgan',
          'email': 'alexandria.longname@verylongdomain.example.com',
          'phone': '98765 43210',
        }),
        201,
      );
    });

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(1.5)),
        child: UserManagementApp(apiService: UserApiService(client: client)),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);

    completer.complete(http.Response(jsonEncode(mockUsers), 200));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Leanne Graham'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add user'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
