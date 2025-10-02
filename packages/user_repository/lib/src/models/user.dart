/// {@template user}
/// User model
/// {@endtemplate}
class User {
  /// {@macro user}
  const User({
    required this.id,
    required this.name,
  });

  /// The user id.
  final String id;

  /// The user name.
  final String name;

  /// The anonymous user.
  static const anonymous = User(id: 'anonymous', name: 'anonymous');

  /// Whether the user is anonymous.
  bool get isAnonymous => this == anonymous;

  @override
  String toString() {
    return 'User(id: $id, name: $name)';
  }
}
