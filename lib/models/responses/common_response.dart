class CommonResponse {
  final int? statusCode;
  final String? message;

  CommonResponse({
    this.statusCode,
    this.message,
  });

  /// Create object from JSON
  factory CommonResponse.fromJson(Map<String, dynamic> json) {
    return CommonResponse(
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
