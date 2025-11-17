
class SalonModel {
  SalonModel({
    required this.salonId,
    required this.salonTitle,
    required this.salonLocation,
    required this.salonDescription,
    required this.salonImage,
    required this.createdAt,
    required this.updatedAt,
    required this.totalReviews,
    required this.rating,
    required this.bestServiceTitle,
  });
  late final String salonId;
  late final String salonTitle;
  late final String salonLocation;
  late final String salonDescription;
  late final String salonImage;
  late final String createdAt;
  late final String updatedAt;
  late final int totalReviews;
  late final int rating;
  late final String bestServiceTitle;

  SalonModel.fromJson(Map<String, dynamic> json) {
    salonId = json['salon_id'] ?? '';
    salonTitle = json['salon_title'] ?? '';
    salonLocation = json['salon_location'] ?? '';
    salonDescription = json['salon_description'] ?? '';
    salonImage = json['salon_image'] ?? '';
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
    totalReviews = json['total_reviews'] ?? 0;
    rating = json['rating'] ?? 0;
    bestServiceTitle = json['best_service_title'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['salon_id'] = salonId;
    data['salon_title'] = salonTitle;
    data['salon_location'] = salonLocation;
    data['salon_description'] = salonDescription;
    data['salon_image'] = salonImage;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['total_reviews'] = totalReviews;
    data['rating'] = rating;
    data['best_service_title'] = bestServiceTitle;
    return data;
  }

  @override
  String toString() {
    return 'SalonModel{id: $salonId, salonName: $salonTitle, salonLocation: $salonLocation, salonDescription: $salonDescription}';
  }
}
