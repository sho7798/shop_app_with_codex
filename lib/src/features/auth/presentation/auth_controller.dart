import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/auth_state.dart';

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    return const AuthState.unauthenticated();
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    state = AuthState.authenticated(email);
  }

  void signOut() {
    state = const AuthState.unauthenticated();
  }
}

final authControllerProvider =
    NotifierProvider<AuthController, AuthState>(AuthController.new);
