class RoomModel {
  final String id;
  final String roomNumber;
  final String type;
  final String beds;
  final double area;
  final String facilities;
  final String price;

  RoomModel({
    required this.id,
    required this.roomNumber,
    required this.type,
    required this.beds,
    required this.area,
    required this.facilities,
    required this.price,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'] ?? '',
      roomNumber: json['roomNumber'] ?? '',
      type: json['type'] ?? 'standard',
      beds: json['beds'] ?? '',
      area: (json['area'] ?? 0).toDouble(),
      facilities: json['facilities'] ?? '',
      price: json['price'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'roomNumber': roomNumber,
      'type': type,
      'beds': beds,
      'area': area,
      'facilities': facilities,
      'price': price,
    };
  }

  // Mock data
  static List<RoomModel> mockRooms = [
    RoomModel(
      id: '1',
      roomNumber: '101',
      type: 'deluxe',
      beds: '1 سرير كينغ',
      area: 45,
      facilities: 'واي فاي، تكييف، تلفزيون',
      price: '75,000 ريال',
    ),
    RoomModel(
      id: '2',
      roomNumber: '203',
      type: 'suite',
      beds: '2 سرير كوين',
      area: 70,
      facilities: 'بلكونة، مطبخ صغير',
      price: '120,000 ريال',
    ),
    RoomModel(
      id: '3',
      roomNumber: 'القاعة أ',
      type: 'hall',
      beds: '-',
      area: 150,
      facilities: 'شاشة عرض، نظام صوتي',
      price: '200,000 ريال',
    ),
  ];
}