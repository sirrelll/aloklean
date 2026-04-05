class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String imageUrl;
  final String address;
  final bool isMitra;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.imageUrl,
    required this.address,
    this.isMitra = false,
  });
}

final UserModel dummyUser = UserModel(
  id: 'U001',
  name: 'Rian',
  email: 'rian@email.com',
  phone: '081234567890',
  imageUrl: 'https://i.pravatar.cc/150?img=3',
  address: 'Jl. Gajah Mada No. 12, Samarinda',
);

final UserModel dummyMitra = UserModel(
  id: 'M001',
  name: 'Siti Aminah',
  email: 'siti@email.com',
  phone: '081298765432',
  imageUrl: 'https://i.pravatar.cc/150?img=5',
  address: 'Samarinda',
  isMitra: true,
);