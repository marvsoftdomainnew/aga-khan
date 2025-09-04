class BlockRequest {
  final String city;

  BlockRequest({required this.city});

  factory BlockRequest.fromJson(Map<String, dynamic> json) {
    return BlockRequest(
      city: json['city'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'city': city,
    };
  }
}
