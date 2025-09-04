class GramResponse {
  final int id;
  final int stateId;
  final String city;
  final String block;
  final String panchayat;
  final String gram;
  final String status;
  final String createdAt;
  final String updatedAt;

  GramResponse({
    required this.id,
    required this.stateId,
    required this.city,
    required this.block,
    required this.panchayat,
    required this.gram,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GramResponse.fromJson(Map<String, dynamic> json) {
    return GramResponse(
      id: json['id'],
      stateId: json['state_id'],
      city: json['city'],
      block: json['block'],
      panchayat: json['panchayat'],
      gram: json['gram'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
