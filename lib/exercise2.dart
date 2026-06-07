// Exercise 2 - User Repository with JSON
// Goal: Practice JSON serialization / deserialization.

import 'dart:convert';


class User {
  String name;
  String email;

  User(this.name, this.email);


  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      json['name'],
      json['email'],
    );
  }

  @override
  String toString() {
    return "User(name: $name, email: $email)";
  }
}


class UserRepository {
  // Simulate fetching JSON data from an API
  Future<List<User>> getUsers() async {
    await Future.delayed(Duration(seconds: 1));

    String jsonData = '''
    [
      {"name": "Truong", "email": "truong@example.com"},
      {"name": "Khanh", "email": "khanh@example.com"},
      {"name": "Minh", "email": "minh@example.com"}
    ]
    ''';


    List<dynamic> decodedData = jsonDecode(jsonData);

    // Convert each JSON object to User object
    return decodedData.map((item) => User.fromJson(item)).toList();
  }
}


Future<void> exercise2() async {
  print("===== Exercise 2: User Repository with JSON =====");

  UserRepository repo = UserRepository();

  List<User> users = await repo.getUsers();


  for (var user in users) {
    print(user);
  }

  print("");
}