class StateRequest {
  final String state;

  StateRequest({required this.state});

  // Convert JSON to model
  factory StateRequest.fromJson(Map<String, dynamic> json) {
    return StateRequest(
      state: json['state'] as String,
    );
  }

  // Convert model to JSON
  Map<String, dynamic> toJson() {
    return {
      'state': state,
    };
  }
}
