import 'package:testing_lab/auth_service.dart';

class AuthRepository {
  final AuthService service;
  AuthRepository(this.service);

  Future<String> signIn(String email, String password) async {
    try {
      final userId = await service.signIn(email, password);
      return userId;
    } catch (e) {
      //
      rethrow;
    }
  }
}
