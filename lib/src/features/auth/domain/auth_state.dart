enum AuthStatus { unauthenticated, authenticated }

class AuthState {
  const AuthState({
    required this.status,
    this.email,
  });

  const AuthState.unauthenticated()
      : status = AuthStatus.unauthenticated,
        email = null;

  const AuthState.authenticated(this.email)
      : status = AuthStatus.authenticated;

  final AuthStatus status;
  final String? email;
}
