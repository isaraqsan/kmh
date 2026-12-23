import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_event.freezed.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.started() = AuthStarted;

  const factory AuthEvent.loginSubmitted({
    required String username,
    required String password,
  }) = LoginSubmitted;

  const factory AuthEvent.logoutRequested() = LogoutRequested;
}
