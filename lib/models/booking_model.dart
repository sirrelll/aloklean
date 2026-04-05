enum ServiceType {
  general,
  deepClean,
}

enum BookingStatus {
  pending,
  confirmed,
  completed,
}

class BookingModel {
  final String id;
  final String cleanerId;
  final String cleanerName;
  final String cleanerImage;
  final double cleanerRating;
  final String address;
  final DateTime visitDate;
  final String visitTime;
  final int durationHours;
  final ServiceType serviceType;
  final int totalPrice;
  final BookingStatus status;
  final DateTime createdAt;

  BookingModel({
    required this.id,
    required this.cleanerId,
    required this.cleanerName,
    required this.cleanerImage,
    required this.cleanerRating,
    required this.address,
    required this.visitDate,
    required this.visitTime,
    required this.durationHours,
    required this.serviceType,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
  });
}