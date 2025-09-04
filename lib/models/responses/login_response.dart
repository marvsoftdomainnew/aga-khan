class LoginResponse {
  final int? statusCode;
  final String? message;
  final String? token;
  final User? user;

  LoginResponse({
    this.statusCode,
    this.message,
    this.token,
    this.user,
  });

  /// From JSON
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      statusCode: json['statusCode'] is int ? json['statusCode'] : null,
      message: json['message']?.toString(),
      token: json['token']?.toString(),
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  /// To JSON
  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'message': message,
      'token': token,
      'user': user?.toJson(),
    };
  }
}

class User {
  final int? id;
  final String? role;
  final String? name;
  final String? email;
  final String? mobile;
  final String? upass;
  final String? uaddress;
  final String? upincode;
  final int? country;
  final int? state;
  final String? city;
  final String? block;
  final String? panchayat;
  final String? gram;
  final String? contactNo;
  final int? active;
  final String? otp;
  final String? qrcode;
  final bool? emailVerified;
  final int? isUpdatePass;
  final String? committe;
  final String? createdAt;
  final String? updatedAt;
  final String? deletedAt;
  final String? billAmount;

  User({
    this.id,
    this.role,
    this.name,
    this.email,
    this.mobile,
    this.upass,
    this.uaddress,
    this.upincode,
    this.country,
    this.state,
    this.city,
    this.block,
    this.panchayat,
    this.gram,
    this.contactNo,
    this.active,
    this.otp,
    this.qrcode,
    this.emailVerified,
    this.isUpdatePass,
    this.committe,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.billAmount,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] is int ? json['id'] : null,
      role: json['role']?.toString(),
      name: json['name']?.toString(),
      email: json['email']?.toString(),
      mobile: json['mobile']?.toString(),
      upass: json['upass']?.toString(),
      uaddress: json['uaddress']?.toString(),
      upincode: json['upincode']?.toString(),
      country: json['country'] is int ? json['country'] : null,
      state: json['state'] is int ? json['state'] : null,
      city: json['city']?.toString(),
      block: json['block']?.toString(),
      panchayat: json['panchayat']?.toString(),
      gram: json['gram']?.toString(),
      contactNo: json['contact_no']?.toString(),
      active: json['active'] is int ? json['active'] : null,
      otp: json['otp']?.toString(),
      qrcode: json['qrcode']?.toString(),
      emailVerified: json['emailVerified'] != null
          ? json['emailVerified'] == true || json['emailVerified'] == 1
          : null,
      isUpdatePass: json['is_update_pass'] is int ? json['is_update_pass'] : null,
      committe: json['committe']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      deletedAt: json['deleted_at']?.toString(),
      billAmount: json['billamount']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'role': role,
      'name': name,
      'email': email,
      'mobile': mobile,
      'upass': upass,
      'uaddress': uaddress,
      'upincode': upincode,
      'country': country,
      'state': state,
      'city': city,
      'block': block,
      'panchayat': panchayat,
      'gram': gram,
      'contact_no': contactNo,
      'active': active,
      'otp': otp,
      'qrcode': qrcode,
      'emailVerified': emailVerified,
      'is_update_pass': isUpdatePass,
      'committe': committe,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'deleted_at': deletedAt,
      'billamount': billAmount,
    };
  }
}
