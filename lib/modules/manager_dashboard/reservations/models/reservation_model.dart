class ReservationModel {
  final String id;
  final String guestName;
  final String room;
  final String status; // confirmed, pending, cancelled
  final String checkInDate;
  final String checkOutDate;
  final String paymentStatus; // paid, unpaid, refundable

  ReservationModel({
    required this.id,
    required this.guestName,
    required this.room,
    required this.status,
    required this.checkInDate,
    required this.checkOutDate,
    required this.paymentStatus,
  });

  factory ReservationModel.fromJson(Map<String, dynamic> json) {
    return ReservationModel(
      id: json['id'] ?? '',
      guestName: json['guestName'] ?? '',
      room: json['room'] ?? '',
      status: json['status'] ?? 'pending',
      checkInDate: json['checkInDate'] ?? '',
      checkOutDate: json['checkOutDate'] ?? '',
      paymentStatus: json['paymentStatus'] ?? 'unpaid',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'guestName': guestName,
      'room': room,
      'status': status,
      'checkInDate': checkInDate,
      'checkOutDate': checkOutDate,
      'paymentStatus': paymentStatus,
    };
  }
}