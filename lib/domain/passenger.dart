class Passenger {
  const Passenger(
    this.firstName,
    this.lastName,
    this.document,
    this.email,
    this.phone,
  );

  final String firstName;
  final String lastName;
  final String document;
  final String email;
  final String phone;

  String get name => '$firstName $lastName';

  bool get isValid =>
      firstName.trim().isNotEmpty &&
      lastName.trim().isNotEmpty &&
      validDocument(document) &&
      validEmail(email) &&
      validPhone(phone);

  static bool validDocument(String value) => value.trim().isNotEmpty;
  static bool validEmail(String value) =>
      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value.trim());
  static bool validPhone(String value) => value.trim().isNotEmpty;
}
