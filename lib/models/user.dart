class User {
  final int? id;
  final String email;
  final String username;
  final String phone;
  final String city; // Simplified from address object for list view
  final Name name;

  User({
    this.id,
    required this.email,
    required this.username,
    required this.phone,
    required this.city,
    required this.name,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      username: json['username'],
      phone: json['phone'] ?? '',
      city: json['address'] != null ? json['address']['city'] ?? '' : '',
      name: Name.fromJson(json['name']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'username': username,
      'phone': phone,
      'address': {'city': city},
      'name': name.toJson(),
    };
  }
}

class Name {
  final String firstname;
  final String lastname;

  Name({required this.firstname, required this.lastname});

  factory Name.fromJson(Map<String, dynamic> json) {
    return Name(
      firstname: json['firstname'],
      lastname: json['lastname'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstname': firstname,
      'lastname': lastname,
    };
  }

  @override
  String toString() => '$firstname $lastname';
}
