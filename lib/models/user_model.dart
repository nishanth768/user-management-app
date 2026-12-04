class UserAddress {
  final String street;
  final String suite;
  final String city;
  final String zipcode;

  UserAddress({
    this.street = '',
    this.suite = '',
    this.city = '',
    this.zipcode = '',
  });

  factory UserAddress.fromJson(Map<String, dynamic> json) {
    return UserAddress(
      street: json['street'] ?? '',
      suite: json['suite'] ?? '',
      city: json['city'] ?? '',
      zipcode: json['zipcode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'street': street,
      'suite': suite,
      'city': city,
      'zipcode': zipcode,
    };
  }

  String get fullAddress {
    final parts = [street, suite, city, zipcode]
        .where((item) => item.trim().isNotEmpty)
        .toList();
    return parts.join(', ');
  }
}

class UserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String website;
  final UserAddress? address;
  final bool isNew;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone = '',
    this.website = '',
    this.address,
    this.isNew = false,
  });

  factory UserModel.fromJson(Map<String, dynamic> json, {bool isNew = false}) {
    return UserModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      website: json['website'] ?? '',
      address: json['address'] != null
          ? UserAddress.fromJson(json['address'] as Map<String, dynamic>)
          : null,
      isNew: isNew,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'website': website,
      if (address != null) 'address': address!.toJson(),
    };
  }

  String get initials {
    final cleanName = name.trim();
    if (cleanName.isEmpty) return '?';

    final parts = cleanName.split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    if (cleanName.length >= 2) {
      return cleanName.substring(0, 2).toUpperCase();
    }
    return cleanName[0].toUpperCase();
  }
}
