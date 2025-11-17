class BookServiceModel {
  BookServiceModel({
    required this.id,
    required this.userId,
    required this.serviceId,
    required this.salonId,
    required this.bookingTime,
    required this.paymentMethod,
    required this.createdAt,
    required this.updatedAt,
  });
  late final int id;
  late final int userId;
  late final int serviceId;
  late final int salonId;
  late final String bookingTime;
  late final String paymentMethod;
  late final String createdAt;
  late final String updatedAt;
  
  BookServiceModel.fromJson(Map<String, dynamic> json){
    id = json['id'];
    userId = json['user_id'];
    serviceId = json['service_id'];
    salonId = json['salon_id'];
    bookingTime = json['booking_time'];
    paymentMethod = json['payment_method'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['service_id'] = serviceId;
    data['salon_id'] = salonId;
    data['booking_time'] = bookingTime;
    data['payment_method'] = paymentMethod;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}