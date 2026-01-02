class PlaceModel {
  final String id;
  final String name;
  final String distance;
  final String type; // shopping, restaurant, entertainment, park
  final String? description;
  final String? workingHours;
  final String? phone;
  final String? imageUrl;

  PlaceModel({
    required this.id,
    required this.name,
    required this.distance,
    required this.type,
    this.description,
    this.workingHours,
    this.phone,
    this.imageUrl,
  });

  factory PlaceModel.fromJson(Map<String, dynamic> json) {
    return PlaceModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      distance: json['distance'] ?? '',
      type: json['type'] ?? 'shopping',
      description: json['description'],
      workingHours: json['workingHours'],
      phone: json['phone'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'distance': distance,
      'type': type,
      'description': description,
      'workingHours': workingHours,
      'phone': phone,
      'imageUrl': imageUrl,
    };
  }

  // Mock data
  static List<PlaceModel> mockPlaces = [
    PlaceModel(
      id: '1',
      name: 'مول اليمن',
      distance: '0.8 كم',
      type: 'shopping',
      description: 'أكبر مول تجاري في صنعاء',
      workingHours: '9:00 صباحاً - 10:00 مساءً',
      phone: '+967 777 111 222',
    ),
    PlaceModel(
      id: '2',
      name: 'حديقة السعيد',
      distance: '1.4 كم',
      type: 'park',
      description: 'حديقة عامة جميلة',
      workingHours: '6:00 صباحاً - 10:00 مساءً',
    ),
    PlaceModel(
      id: '3',
      name: 'مطعم النهضة',
      distance: '300 م',
      type: 'restaurant',
      description: 'مطعم يمني تقليدي',
      workingHours: '12:00 ظهراً - 12:00 منتصف الليل',
      phone: '+967 777 333 444',
    ),
  ];
}