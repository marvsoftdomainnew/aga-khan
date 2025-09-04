class LogoutResponse {
  final int? statusCode;
  final String? message;

  LogoutResponse({
    this.statusCode,
    this.message,
  });

  /// From JSON
  factory LogoutResponse.fromJson(Map<String, dynamic> json) {
    return LogoutResponse(
      statusCode: json['statusCode'] is int ? json['statusCode'] : null,
      message: json['message']?.toString(),
    );
  }

  /// To JSON
  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'message': message,
    };
  }
}
