class AuthService {
  static final AuthService instance = AuthService._();
  AuthService._();

  /// Mock login: accepts any non-empty username/password and returns success after delay.
  Future<bool> login(String username, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (username.isNotEmpty && password.isNotEmpty) return true;
    return false;
  }
}
