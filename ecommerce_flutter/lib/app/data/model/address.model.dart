class Address {
  int? id;
  int? userId;
  String? recipientName;
  String? line1;
  String? line2;
  String? city;
  String? state;
  String? postalCode;
  String? country;
  String? phone;
  String? isDefault;
  double? latitude;
  double? longitude;
  String? placeId;
  String? createdAt;
  String? updatedAt;

  Address(
      {this.id,
        this.userId,
        this.recipientName,
        this.line1,
        this.line2,
        this.city,
        this.state,
        this.postalCode,
        this.country,
        this.phone,
        this.isDefault,
        this.latitude,
        this.longitude,
        this.placeId,
        this.createdAt,
        this.updatedAt});

  Address.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    recipientName = json['recipient_name'];
    line1 = json['line1'];
    line2 = json['line2'];
    city = json['city'];
    state = json['state'];
    postalCode = json['postal_code'];
    country = json['country'];
    phone = json['phone'];
    isDefault = json['is_default'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    placeId = json['place_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['recipient_name'] = this.recipientName;
    data['line1'] = this.line1;
    data['line2'] = this.line2;
    data['city'] = this.city;
    data['state'] = this.state;
    data['postal_code'] = this.postalCode;
    data['country'] = this.country;
    data['phone'] = this.phone;
    data['is_default'] = this.isDefault;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['place_id'] = this.placeId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}