import 'package:segcdmx_app/core/services/auth_service.dart';

class LoginController {
  final AuthService _auth = AuthService.instance;

  Future<bool> login(String username, String password) async {
    return await _auth.login(username, password);
  }
}
