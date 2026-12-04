import 'package:flutter_test/flutter_test.dart';
import 'package:user_management_app/models/user_model.dart';

void main() {
  group('UserModel', () {
    test('parses complete user JSON', () {
      final json = {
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
      };

      final user = UserModel.fromJson(json);

      expect(user.id, 1);
      expect(user.name, 'Leanne Graham');
      expect(user.email, 'Sincere@april.biz');
      expect(user.phone, '1-770-736-8031 x56442');
      expect(user.website, 'hildegard.org');
      expect(
        user.address?.fullAddress,
        'Kulas Light, Apt. 556, Gwenborough, 92998-3874',
      );
      expect(user.initials, 'LG');
      expect(user.isNew, isFalse);
    });

    test('parses POST response JSON without address or website', () {
      final json = {
        'id': 11,
        'name': 'Alex Morgan',
        'email': 'alex@example.com',
        'phone': '98765 43210',
      };

      final user = UserModel.fromJson(json, isNew: true);

      expect(user.id, 11);
      expect(user.name, 'Alex Morgan');
      expect(user.website, isEmpty);
      expect(user.address, isNull);
      expect(user.initials, 'AM');
      expect(user.isNew, isTrue);
    });

    test('serializes user to JSON', () {
      final user = UserModel(
        id: 2,
        name: 'Ervin Howell',
        email: 'Shanna@melissa.tv',
        phone: '010-692-6593 x09125',
        website: 'anastasia.net',
      );

      final json = user.toJson();

      expect(json['id'], 2);
      expect(json['name'], 'Ervin Howell');
      expect(json['email'], 'Shanna@melissa.tv');
      expect(json['phone'], '010-692-6593 x09125');
      expect(json['website'], 'anastasia.net');
    });
  });
}
