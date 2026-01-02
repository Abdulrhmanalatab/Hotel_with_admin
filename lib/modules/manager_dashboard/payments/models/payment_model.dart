class PaymentModel {
  String id;
  String paymentNumber;
  String amount;
  String status; // pending, approved, rejected
  String date;

  PaymentModel({
    required this.id,
    required this.paymentNumber,
    required this.amount,
    required this.status,
    required this.date,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] ?? '',
      paymentNumber: json['paymentNumber'] ?? '',
      amount: json['amount'] ?? '',
      status: json['status'] ?? 'pending',
      date: json['date'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'paymentNumber': paymentNumber,
      'amount': amount,
      'status': status,
      'date': date,
    };
  }

  // Mock data
  static List<PaymentModel> mockPayments = [
    PaymentModel(
      id: '1',
      paymentNumber: '#2219',
      amount: '120\$',
      status: 'pending',
      date: '15 يناير 2023',
    ),
    PaymentModel(
      id: '2',
      paymentNumber: '#2220',
      amount: '300\$',
      status: 'approved',
      date: '12 يناير 2023',
    ),
    PaymentModel(
      id: '3',
      paymentNumber: '#2221',
      amount: '60\$',
      status: 'rejected',
      date: '10 يناير 2023',
    ),
  ];
}