import 'package:testing_lab/auth_service.dart';

class FakeAuthServiceSuccess implements AuthService {
  @override
  Future<String> signIn(String email, String password) async => 'fake-user-id';
}

class FakeAuthServiceFailure implements AuthService {
  @override
  Future<String> signIn(String email, String password) async {
    throw Exception('invalid credentials');
  }
}

