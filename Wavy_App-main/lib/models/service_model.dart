class ServiceModel {
  ServiceModel({
    required this.serviceId,
    required this.salonId,
    required this.serviceName,
    required this.servicePrice,
    required this.description,
    required this.rating,
    required this.busy,
    required this.createdAt,
    required this.updatedAt,
  });
  late final int serviceId;
  late final int salonId;
  late final String serviceName;
  late final String servicePrice;
  late final String description;
  late final String rating;
  late final int? busy;
  late final String createdAt;
  late final String updatedAt;

  ServiceModel.fromJson(Map<String, dynamic> json) {
    serviceId = json['service_id'] ?? 1;
    salonId = json['salon_id'] ?? 1;
    serviceName = json['title'] ?? '';
    servicePrice = json['price'] ?? '';
    description = json['description'] ?? '';
    rating = json['rating'] ?? '';
    busy = json['busy'] != null ? json['busy'] as int? : 0;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['service_id'] = serviceId;
    data['salon_id'] = salonId;
    data['title'] = serviceName;
    data['price'] = servicePrice;
    data['description'] = description;
    data['rating'] = rating;
    data['busy'] = busy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
