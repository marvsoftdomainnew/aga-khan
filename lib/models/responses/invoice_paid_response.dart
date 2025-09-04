class InvoicePaidResponse {
  final int status;
  final String msg;

  InvoicePaidResponse({
    required this.status,
    required this.msg,
  });

  // From JSON
  factory InvoicePaidResponse.fromJson(Map<String, dynamic> json) {
    return InvoicePaidResponse(
      status: json['status'] as int,
      msg: json['msg'] as String,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'msg': msg,
    };
  }
}
