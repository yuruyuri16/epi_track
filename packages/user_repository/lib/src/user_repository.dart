import 'package:user_repository/user_repository.dart';

/// {@template user_repository}
/// A Very Good Project created by Very Good CLI.
/// {@endtemplate}
class UserRepository {
  /// {@macro user_repository}
  const UserRepository();

  ///
  Future<User?> getUserById(String id) async {
    return User(id: id, name: 'test');
  }
}
