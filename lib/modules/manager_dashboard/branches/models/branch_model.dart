class BranchModel {
  final String id;
  final String name;
  final String city;
  final String address;
  final String phone;
  final String email;
  final bool isMain;
  final List<String> images;

  BranchModel({
    required this.id,
    required this.name,
    required this.city,
    required this.address,
    required this.phone,
    required this.email,
    required this.isMain,
    required this.images,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      city: json['city'] ?? '',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      isMain: json['isMain'] ?? false,
      images: List<String>.from(json['images'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city,
      'address': address,
      'phone': phone,
      'email': email,
      'isMain': isMain,
      'images': images,
    };
  }

  // Mock data
  static List<BranchModel> mockBranches = [
    BranchModel(
      id: '1',
      name: 'الفرع الرئيسي',
      city: 'عدن',
      address: 'عدن - خليج عدن، شارع المعلا',
      phone: '+967 777 123 456',
      email: 'main@sunrise-palace.com',
      isMain: true,
      images: [
        'https://images.unsplash.com/photo-1566073771259-6a8506099945',
        'https://images.unsplash.com/photo-1586300912110-6c43b1fe16a9',
      ],
    ),
    BranchModel(
      id: '2',
      name: 'الفرع الثانوي',
      city: 'إب',
      address: 'إب - المدينة القديمة، شارع السوق',
      phone: '+967 777 654 321',
      email: 'ib@sunrise-palace.com',
      isMain: false,
      images: [
        'https://images.unsplash.com/photo-1589820296156-6a1f4c6a53e3',
      ],
    ),
  ];
}