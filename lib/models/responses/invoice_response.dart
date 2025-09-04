class InvoiceResponse {
  final int status;
  final List<Invoice> invoices;

  InvoiceResponse({
    required this.status,
    required this.invoices,
  });

  factory InvoiceResponse.fromJson(Map<String, dynamic> json) {
    return InvoiceResponse(
      status: json['status'] ?? 0,
      invoices: (json['invoice'] as List<dynamic>?)
              ?.map((e) => Invoice.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'invoice': invoices.map((e) => e.toJson()).toList(),
    };
  }
}

class Invoice {
  final int id;
  final String project;
  final String invoiceNumber;
  final String invoiceDate;
  final String invoiceMonth;
  final String invoiceYear;
  final String dueDate;
  final int userId;
  final String customerId;
  final String customerName;
  final String customerContact;
  final String customerAddress;
  final String? waterMeterNumber;
  final String? previousReading;
  final String? currentReading;
  final String? consumption;
  final String amount;
  final String qrcode;
  final String uploadqr;
  final String? transactionFile;
  final String paymentStatus;
  final String createdAt;
  final String updatedAt;

  Invoice({
    required this.id,
    required this.project,
    required this.invoiceNumber,
    required this.invoiceDate,
    required this.invoiceMonth,
    required this.invoiceYear,
    required this.dueDate,
    required this.userId,
    required this.customerId,
    required this.customerName,
    required this.customerContact,
    required this.customerAddress,
    this.waterMeterNumber,
    this.previousReading,
    this.currentReading,
    this.consumption,
    required this.amount,
    required this.qrcode,
    required this.uploadqr,
    this.transactionFile,
    required this.paymentStatus,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      id: json['id'] ?? 0,
      project: json['project'] ?? '',
      invoiceNumber: json['invoice_number'] ?? '',
      invoiceDate: json['invoice_date'] ?? '',
      invoiceMonth: json['invoice_month'] ?? '',
      invoiceYear: json['invoice_year'] ?? '',
      dueDate: json['due_date'] ?? '',
      userId: json['user_id'] ?? 0,
      customerId: json['customer_id'] ?? '',
      customerName: json['customer_name'] ?? '',
      customerContact: json['customer_contact'] ?? '',
      customerAddress: json['customer_address'] ?? '',
      waterMeterNumber: json['water_meter_number'],
      previousReading: json['previous_reading'],
      currentReading: json['current_reading'],
      consumption: json['consumption'],
      amount: json['amount'] ?? '0',
      qrcode: json['qrcode'] ?? '',
      uploadqr: json['uploadqr'] ?? '',
      transactionFile: json['transaction_file'],
      paymentStatus: json['payment_status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'project': project,
      'invoice_number': invoiceNumber,
      'invoice_date': invoiceDate,
      'invoice_month': invoiceMonth,
      'invoice_year': invoiceYear,
      'due_date': dueDate,
      'user_id': userId,
      'customer_id': customerId,
      'customer_name': customerName,
      'customer_contact': customerContact,
      'customer_address': customerAddress,
      'water_meter_number': waterMeterNumber,
      'previous_reading': previousReading,
      'current_reading': currentReading,
      'consumption': consumption,
      'amount': amount,
      'qrcode': qrcode,
      'uploadqr': uploadqr,
      'transaction_file': transactionFile,
      'payment_status': paymentStatus,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
