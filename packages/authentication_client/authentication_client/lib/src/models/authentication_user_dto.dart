/// {@template authentication_user_dto}
/// A user authentication data transfer object.
/// {@endtemplate}
final class AuthenticationUserDto {
  /// {@macro authentication_user_dto}
  const AuthenticationUserDto({
    required this.id,
  });

  /// The user's ID.
  final String id;
}
