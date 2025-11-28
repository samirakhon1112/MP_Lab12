import 'package:flutter_test/flutter_test.dart';
import 'package:testing_lab/user_profile.dart';

void main() {
  test('reproduce null crash', () {
    final profile = UserProfile(null, 20);
    expect(
      () => profile.greeting(),
      throwsA(
        anyOf(
          isA<NoSuchMethodError>(),
          isA<TypeError>(),
        ),
      ),
    );
  });
}
