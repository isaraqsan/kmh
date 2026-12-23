import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/usecases/get_session.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState>
    with ChangeNotifier {
  AuthBloc({
    required Login login,
    required Logout logout,
    required GetSession getSession,
  })  : _login = login,
        _logout = logout,
        _getSession = getSession,
        super(const AuthState()) {
    on<AuthStarted>(_onAuthStarted);
    on<LoginSubmitted>(_onLoginSubmitted);
    on<LogoutRequested>(_onLogoutRequested);
  }

  final Login _login;
  final Logout _logout;
  final GetSession _getSession;

  @override
  Future<void> close() {
    dispose();
    return super.close();
  }

  void _emitAndNotify(Emitter<AuthState> emit, AuthState state) {
    emit(state);
    notifyListeners();
  }

  Future<void> _onAuthStarted(
    AuthStarted event,
    Emitter<AuthState> emit,
  ) async {
    _emitAndNotify(
      emit,
      const AuthState(status: AuthStatus.unknown, loading: true),
    );
    try {
      final session = await _getSession(const NoParams());
      _emitAndNotify(
        emit,
        session == null
            ? const AuthState(status: AuthStatus.unauthenticated)
            : AuthState(
                status: AuthStatus.authenticated,
                session: session,
              ),
      );
    } on Failure catch (failure) {
      _emitAndNotify(
        emit,
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: failure.message,
        ),
      );
    } catch (_) {
      _emitAndNotify(
        emit,
        const AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: 'Gagal memeriksa sesi',
        ),
      );
    }
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    _emitAndNotify(
      emit,
      const AuthState(
        status: AuthStatus.unauthenticated,
        loading: true,
      ),
    );
    try {
      final session = await _login(
        LoginParams(
          username: event.username,
          password: event.password,
        ),
      );
      _emitAndNotify(
        emit,
        AuthState(
          status: AuthStatus.authenticated,
          session: session,
        ),
      );
    } on Failure catch (failure) {
      _emitAndNotify(
        emit,
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: failure.message,
        ),
      );
    } catch (_) {
      _emitAndNotify(
        emit,
        const AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: 'Login gagal',
        ),
      );
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    _emitAndNotify(
      emit,
      const AuthState(
        status: AuthStatus.authenticated,
        loading: true,
      ),
    );
    try {
      await _logout(const NoParams());
      _emitAndNotify(
        emit,
        const AuthState(status: AuthStatus.unauthenticated),
      );
    } on Failure catch (failure) {
      _emitAndNotify(
        emit,
        AuthState(
          status: AuthStatus.authenticated,
          errorMessage: failure.message,
        ),
      );
    } catch (_) {
      _emitAndNotify(
        emit,
        const AuthState(
          status: AuthStatus.authenticated,
          errorMessage: 'Logout gagal',
        ),
      );
    }
  }
}
