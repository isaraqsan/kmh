import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/auth_session.dart';

part 'auth_state.freezed.dart';

enum AuthStatus {
  unknown,
  authenticated,
  unauthenticated,
}

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStatus.unknown) AuthStatus status,
    @Default(false) bool loading,
    String? errorMessage,
    AuthSession? session,
  }) = _AuthState;
}
