class LoginRequest {
  final String mobile;
  final String password;

  LoginRequest({
    required this.mobile,
    required this.password,
  });

  /// Convert object to JSON (for API request)
  Map<String, dynamic> toJson() {
    return {
      'mobile': mobile,
      'password': password,
    };
  }

}
