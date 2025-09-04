class DashboardDataResponse {
  final int? statusCode;
  final int? beneficiaries;
  final String? billedAmount;
  final num? collectAmount;
  final num? dueAmount;

  DashboardDataResponse({
    this.statusCode,
    this.beneficiaries,
    this.billedAmount,
    this.collectAmount,
    this.dueAmount,
  });

  /// Factory constructor to create from JSON safely
  factory DashboardDataResponse.fromJson(Map<String, dynamic> json) {
    return DashboardDataResponse(
      statusCode: json['statusCode'] as int?,
      beneficiaries: _parseInt(json['beneficiaries']),
      billedAmount: json['billedamount']?.toString(),
      collectAmount: _parseNum(json['collectamount']),
      dueAmount: _parseNum(json['dueamount']),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'beneficiaries': beneficiaries,
      'billedamount': billedAmount,
      'collectamount': collectAmount,
      'dueamount': dueAmount,
    };
  }

  /// Helpers to safely parse numbers
  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    if (value is num) return value.toInt();
    return null;
  }

  static num? _parseNum(dynamic value) {
    if (value == null) return null;
    if (value is num) return value;
    if (value is String) return num.tryParse(value);
    return null;
  }
}
