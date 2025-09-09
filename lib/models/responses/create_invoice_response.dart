class CreateInvoiceResponse {
  final int? status;
  final String? msg;
  final List<BeneficiaryList>? beneficiaries;

  CreateInvoiceResponse({
    this.status,
    this.msg,
    this.beneficiaries,
  });

  /// From JSON
  factory CreateInvoiceResponse.fromJson(Map<String, dynamic> json) {
    return CreateInvoiceResponse(
      status: json['status'] is int ? json['status'] : int.tryParse(json['status']?.toString() ?? ''),
      msg: json['msg']?.toString(),
      beneficiaries: json['beneficiaries'] is List
          ? (json['beneficiaries'] as List)
          .map((e) => BeneficiaryList.fromJson(e))
          .toList()
          : null,
    );
  }

  /// To JSON
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'msg': msg,
      'beneficiaries': beneficiaries?.map((e) => e.toJson()).toList(),
    };
  }
}
class BeneficiaryList {
  final int? id;
  final int? userId;
  final String? date;
  final String? month;
  final String? project;
  final String? name;
  final String? mobile;
  final String? address;
  final String? state;
  final String? city;
  final String? block;
  final String? panchayat;
  final String? gram;
  final String? status;
  final String? billMonth;
  final String? billYear;
  final String? createdAt;
  final String? updatedAt;

  BeneficiaryList({
    this.id,
    this.userId,
    this.date,
    this.month,
    this.project,
    this.name,
    this.mobile,
    this.address,
    this.state,
    this.city,
    this.block,
    this.panchayat,
    this.gram,
    this.status,
    this.billMonth,
    this.billYear,
    this.createdAt,
    this.updatedAt,
  });

  /// From JSON
  factory BeneficiaryList.fromJson(Map<String, dynamic> json) {
    return BeneficiaryList(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? ''),
      userId: json['user_id'] is int ? json['user_id'] : int.tryParse(json['user_id']?.toString() ?? ''),
      date: json['date']?.toString(),
      month: json['month']?.toString(),
      project: json['project']?.toString(),
      name: json['name']?.toString(),
      mobile: json['mobile']?.toString(),
      address: json['address']?.toString(),
      state: json['state']?.toString(),
      city: json['city']?.toString(),
      block: json['block']?.toString(),
      panchayat: json['panchayat']?.toString(),
      gram: json['gram']?.toString(),
      status: json['status']?.toString(),
      billMonth: json['billmonth']?.toString(),
      billYear: json['billyear']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
    );
  }

  /// To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'date': date,
      'month': month,
      'project': project,
      'name': name,
      'mobile': mobile,
      'address': address,
      'state': state,
      'city': city,
      'block': block,
      'panchayat': panchayat,
      'gram': gram,
      'status': status,
      'billmonth': billMonth,
      'billyear': billYear,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
