class CityResponse {
  final List<City> city;
  final int statusCode;

  CityResponse({
    required this.city,
    required this.statusCode,
  });

  factory CityResponse.fromJson(Map<String, dynamic> json) {
    return CityResponse(
      city: (json['city'] as List<dynamic>)
          .map((e) => City.fromJson(e as Map<String, dynamic>))
          .toList(),
      statusCode: json['statusCode'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'city': city.map((e) => e.toJson()).toList(),
      'statusCode': statusCode,
    };
  }
}

class City {
  final int id;
  final int stateId;
  final String city;
  final String status;
  final String createdAt;
  final String updatedAt;

  City({
    required this.id,
    required this.stateId,
    required this.city,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'] as int,
      stateId: json['state_id'] as int,
      city: json['city'] as String,
      status: json['status'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'state_id': stateId,
      'city': city,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
