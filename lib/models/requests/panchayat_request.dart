class PanchayatRequest {
  final String block;

  PanchayatRequest({required this.block});

  factory PanchayatRequest.fromJson(Map<String, dynamic> json) {
    return PanchayatRequest(
      block: json['block'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'block': block,
    };
  }
}
