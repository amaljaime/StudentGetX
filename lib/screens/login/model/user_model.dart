class UserModel {
  final String username;
  final String password;

  UserModel({required this.username, required this.password});
}

// ignore: non_constant_identifier_names
List<UserModel> AppUsers = [
  UserModel(username: 'amal', password: '12345'),
  UserModel(username: 'user', password: '12345'),
  UserModel(username: '123', password: '123'),
];
