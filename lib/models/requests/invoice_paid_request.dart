class InvoicePaidRequest {
  final String month;
  final String year;

  InvoicePaidRequest({
    required this.month,
    required this.year,
  });

  // From JSON
  factory InvoicePaidRequest.fromJson(Map<String, dynamic> json) {
    return InvoicePaidRequest(
      month: json['month'] as String,
      year: json['Year'] as String, // Note: JSON key is "Year"
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'month': month,
      'Year': year,
    };
  }
}
