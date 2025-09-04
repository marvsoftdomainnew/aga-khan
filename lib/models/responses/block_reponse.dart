class BlockResponse {
  final int id;
  final int stateId;
  final String city;
  final String block;
  final int status;
  final String createdAt;
  final String updatedAt;

  BlockResponse({
    required this.id,
    required this.stateId,
    required this.city,
    required this.block,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BlockResponse.fromJson(Map<String, dynamic> json) {
    return BlockResponse(
      id: json['id'] as int,
      stateId: json['state_id'] as int,
      city: json['city'] as String,
      block: json['block'] as String,
      status: json['status'] as int,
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
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
