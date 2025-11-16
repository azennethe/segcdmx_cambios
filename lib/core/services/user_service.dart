class UserService {
  static final UserService instance = UserService._();
  UserService._();

  String? _currentUser;
  String? _currentEmail;

  String? get currentUser => _currentUser;
  String? get currentEmail => _currentEmail;

  void setUser(String username, String email) {
    _currentUser = username;
    _currentEmail = email;
  }

  void logout() {
    _currentUser = null;
    _currentEmail = null;
  }
}
