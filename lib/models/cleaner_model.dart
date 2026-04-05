class CleanerModel {
  final String id;
  final String name;
  final double rating;
  final double distanceKm;
  final int pricePerHour;
  final String imageUrl;
  final bool isBestSeller;
  final double latitude;
  final double longitude;

  CleanerModel({
    required this.id,
    required this.name,
    required this.rating,
    required this.distanceKm,
    required this.pricePerHour,
    required this.imageUrl,
    this.isBestSeller = false,
    required this.latitude,
    required this.longitude,
  });
}

final List<CleanerModel> dummyCleaners = [
  CleanerModel(
    id: '1',
    name: 'Budi Santoso',
    rating: 4.9,
    distanceKm: 1.2,
    pricePerHour: 75000,
    imageUrl: 'https://i.pravatar.cc/150?img=11',
    isBestSeller: true,
    latitude: -0.5020,
    longitude: 117.1530,
  ),
  CleanerModel(
    id: '2',
    name: 'Siti Aminah',
    rating: 4.7,
    distanceKm: 2.5,
    pricePerHour: 60000,
    imageUrl: 'https://i.pravatar.cc/150?img=5',
    isBestSeller: false,
    latitude: -0.5120,
    longitude: 117.1430,
  ),
  CleanerModel(
    id: '3',
    name: 'Andi Wijaya',
    rating: 4.8,
    distanceKm: 0.8,
    pricePerHour: 80000,
    imageUrl: 'https://i.pravatar.cc/150?img=15',
    isBestSeller: false,
    latitude: -0.4950,
    longitude: 117.1620,
  ),
];