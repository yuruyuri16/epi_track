/// {@template user}
/// A user.
/// {@endtemplate}
class AuthenticationUser {
  /// {@macro user}
  const AuthenticationUser({
    required this.id,
  });

  /// The user's unique identifier.
  final String id;
}
