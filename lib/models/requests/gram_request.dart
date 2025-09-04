class GramRequest {
  final String panchayat;

  GramRequest({required this.panchayat});

  Map<String, dynamic> toJson() {
    return {
      "panchayat": panchayat,
    };
  }
}
