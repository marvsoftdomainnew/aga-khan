class AddBeneficiaryRequest {
  final List<Map<String, dynamic>> beneficiaries;

  AddBeneficiaryRequest({
    required this.beneficiaries,
  });

  // ✅ Factory constructor
  factory AddBeneficiaryRequest.fromJson(Map<String, dynamic> json) {
    return AddBeneficiaryRequest(
      beneficiaries: List<Map<String, dynamic>>.from(json['beneficiaries'] ?? []),
    );
  }

  // ✅ Convert object to JSON
  Map<String, dynamic> toJson() {
    return {
      'beneficiaries': beneficiaries,
    };
  }
}

