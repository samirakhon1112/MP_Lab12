class UserProfile {
  String? displayName;
  int age;

  UserProfile(this.displayName, this.age);

  String greeting() {
    // Crash when displayName is null
    return 'Hello, ${displayName!.toUpperCase()}';
  }
}
