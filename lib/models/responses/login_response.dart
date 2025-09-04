class LoginResponse {
  final int? statusCode;
  final String? message;
  final String? token;

  LoginResponse({
    this.statusCode,
    this.message,
    this.token,
  });

  /// From JSON
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      statusCode: json['statusCode'] is int ? json['statusCode'] : null,
      message: json['message']?.toString(),
      token: json['token']?.toString(),
    );
  }

  /// To JSON
  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'message': message,
      'token': token,
    };
  }
}
