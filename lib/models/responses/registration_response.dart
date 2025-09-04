class RegistrationResponse {
  final int? statusCode;
  final String? message;

  RegistrationResponse({
    this.statusCode,
    this.message,
  });

  /// Create object from JSON
  factory RegistrationResponse.fromJson(Map<String, dynamic> json) {
    return RegistrationResponse(
      statusCode: json['statusCode'] as int?,
      message: json['message'] as String?,
    );
  }

  /// Convert object to JSON
  Map<String, dynamic> toJson() {
    return {
      "statusCode": statusCode,
      "message": message,
    };
  }
}
