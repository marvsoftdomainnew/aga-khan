class PanchayatResponse {
  final int id;
  final int stateId;
  final String city;
  final String block;
  final String panchayat;
  final String status;
  final String createdAt;
  final String updatedAt;

  PanchayatResponse({
    required this.id,
    required this.stateId,
    required this.city,
    required this.block,
    required this.panchayat,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PanchayatResponse.fromJson(Map<String, dynamic> json) {
    return PanchayatResponse(
      id: json['id'] as int,
      stateId: json['state_id'] as int,
      city: json['city'] as String,
      block: json['block'] as String,
      panchayat: json['panchayat'] as String,
      status: json['status'].toString(),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'state_id': stateId,
      'city': city,
      'block': block,
      'panchayat': panchayat,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
