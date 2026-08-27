enum UserRole { artisan, customer, b2bBuyer }

class UserModel {
  final String id;
  final String name;
  final String phone;
  final String location;
  final String language;
  final UserRole role;
  final String? shopName;
  final String? profilePhoto;
  final String? craftCategory;
  final double rating;
  final int totalProducts;

  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.location,
    this.language = 'en',
    this.role = UserRole.artisan,
    this.shopName,
    this.profilePhoto,
    this.craftCategory,
    this.rating = 4.8,
    this.totalProducts = 0,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      location: json['location'] as String,
      language: json['language'] as String? ?? 'en',
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.artisan,
      ),
      shopName: json['shopName'] as String?,
      profilePhoto: json['profilePhoto'] as String?,
      craftCategory: json['craftCategory'] as String?,
      rating: (json['rating'] as num?)?.toDouble() ?? 4.8,
      totalProducts: json['totalProducts'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'phone': phone,
    'location': location,
    'language': language,
    'role': role.name,
    'shopName': shopName,
    'profilePhoto': profilePhoto,
    'craftCategory': craftCategory,
    'rating': rating,
    'totalProducts': totalProducts,
  };
}
