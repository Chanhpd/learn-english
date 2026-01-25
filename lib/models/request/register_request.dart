/// Register request model
class RegisterRequest {
  final String name;
  final String email;
  final String password;
  final String passwordConfirmation;

  const RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
    String? passwordConfirmation,
  }) : passwordConfirmation = passwordConfirmation ?? password;

  /// Convert to JSON for API
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
  }

  @override
  String toString() {
    return 'RegisterRequest(name: $name, email: $email)';
  }
}
