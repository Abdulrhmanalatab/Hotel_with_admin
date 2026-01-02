class OfferModel {
  final String id;
  final String name;
  final String originalPrice;
  final String discountedPrice;
  final String meals;
  final String refundable;
  final String minStay;
  final String? inclusions;

  OfferModel({
    required this.id,
    required this.name,
    required this.originalPrice,
    required this.discountedPrice,
    required this.meals,
    required this.refundable,
    required this.minStay,
    this.inclusions,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      originalPrice: json['originalPrice'] ?? '',
      discountedPrice: json['discountedPrice'] ?? '',
      meals: json['meals'] ?? '',
      refundable: json['refundable'] ?? '',
      minStay: json['minStay'] ?? '',
      inclusions: json['inclusions'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'originalPrice': originalPrice,
      'discountedPrice': discountedPrice,
      'meals': meals,
      'refundable': refundable,
      'minStay': minStay,
      'inclusions': inclusions,
    };
  }

  // Mock data
  static List<OfferModel> mockOffers = [
    OfferModel(
      id: '1',
      name: 'باقة الاسترخاء الديلوكس',
      originalPrice: '80\$ للليلة',
      discountedPrice: '60\$ للليلة',
      meals: 'الإفطار مشمول',
      refundable: 'نعم',
      minStay: 'ليلتان',
    ),
    OfferModel(
      id: '2',
      name: 'عطلة نهاية الأسبوع الخاصة',
      originalPrice: '50\$ للليلة',
      discountedPrice: '50\$ للليلة',
      meals: 'عشاء + موقف سيارات مجاني',
      refundable: 'نعم',
      minStay: 'ليلة',
      inclusions: 'عشاء + موقف سيارات مجاني',
    ),
  ];
}