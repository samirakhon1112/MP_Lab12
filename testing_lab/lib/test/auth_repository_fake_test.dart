import 'package:flutter_test/flutter_test.dart';
import 'package:testing_lab/auth_repository.dart';
import 'fake_auth_service.dart';

void main() {
  test('fake success', () async {
    final repo = AuthRepository(FakeAuthServiceSuccess());
    final id = await repo.signIn('a', 'b');
    expect(id, 'fake-user-id');
  });

  test('fake failure', () async {
    final repo = AuthRepository(FakeAuthServiceFailure());
    expect(() => repo.signIn('a', 'b'), throwsException);
  });
}
