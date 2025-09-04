class RegistrationRequest {
  final String name;
  final String email;
  final String mobile;
  final String password;
  final String passwordConfirmation;
  final String state;
  final String city;
  final String block;
  final String panchayat;
  final String gram;
  final int amount;
  final String committee;
  final String upi;

  RegistrationRequest({
    required this.name,
    required this.email,
    required this.mobile,
    required this.password,
    required this.passwordConfirmation,
    required this.state,
    required this.city,
    required this.block,
    required this.panchayat,
    required this.gram,
    required this.amount,
    required this.committee,
    required this.upi,
  });

  /// Convert object to JSON
  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "email": email,
      "mobile": mobile,
      "password": password,
      "password_confirmation": passwordConfirmation,
      "state": state,
      "city": city,
      "block": block,
      "panchayat": panchayat,
      "gram": gram,
      "amount": amount,
      "committee": committee,
      "upi": upi,
    };
  }

  /// Create object from JSON
  factory RegistrationRequest.fromJson(Map<String, dynamic> json) {
    return RegistrationRequest(
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      mobile: json["mobile"] ?? "",
      password: json["password"] ?? "",
      passwordConfirmation: json["password_confirmation"] ?? "",
      state: json["state"] ?? "",
      city: json["city"] ?? "",
      block: json["block"] ?? "",
      panchayat: json["panchayat"] ?? "",
      gram: json["gram"] ?? "",
      amount: json["amount"] ?? 0,
      committee: json["committee"] ?? "",
      upi: json["upi"] ?? "",
    );
  }
}
