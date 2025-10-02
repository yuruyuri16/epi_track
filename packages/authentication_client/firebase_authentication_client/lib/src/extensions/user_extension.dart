import 'package:authentication_client/authentication_client.dart'
    show AuthenticationUserDto;
import 'package:firebase_auth/firebase_auth.dart' show User;

/// Extension on nullable [User].
extension UserX on User? {
  /// Converts a firebase [User] to an [AuthenticationUserDto].
  AuthenticationUserDto? get toAuthenticationUserDto {
    final user = this;
    return user != null ? AuthenticationUserDto(id: user.uid) : null;
  }
}
