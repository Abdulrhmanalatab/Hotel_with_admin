class TransactionModel {
  final String id;
  final String hotelName;
  final String amount;
  final String date;
  final String status; // completed, pending

  TransactionModel({
    required this.id,
    required this.hotelName,
    required this.amount,
    required this.date,
    required this.status,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] ?? '',
      hotelName: json['hotelName'] ?? '',
      amount: json['amount'] ?? '',
      date: json['date'] ?? '',
      status: json['status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'hotelName': hotelName,
      'amount': amount,
      'date': date,
      'status': status,
    };
  }

  // Mock data
  static List<TransactionModel> mockTransactions = [
    TransactionModel(
      id: '1',
      hotelName: 'كورال جيت ريزورت',
      amount: '230\$',
      date: '15 يناير 2023',
      status: 'completed',
    ),
    TransactionModel(
      id: '2',
      hotelName: 'صن رايز بالاس',
      amount: '450\$',
      date: '14 يناير 2023',
      status: 'completed',
    ),
    TransactionModel(
      id: '3',
      hotelName: 'رويال أوركيد',
      amount: '180\$',
      date: '13 يناير 2023',
      status: 'pending',
    ),
  ];
}