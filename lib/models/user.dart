class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profileImage;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final String country;
  final List<String> favoriteIds;
  final List<String> cartIds;
  final String joinDate;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    required this.favoriteIds,
    required this.cartIds,
    required this.joinDate,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? profileImage,
    String? address,
    String? city,
    String? state,
    String? zipCode,
    String? country,
    List<String>? favoriteIds,
    List<String>? cartIds,
    String? joinDate,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      country: country ?? this.country,
      favoriteIds: favoriteIds ?? this.favoriteIds,
      cartIds: cartIds ?? this.cartIds,
      joinDate: joinDate ?? this.joinDate,
    );
  }
}
