class AddressRequest {
  int? userId;
  String? recipientName;
  String? line1;
  String? line2;
  String? city;
  String? state;
  int? postalCode;
  String? country;
  String? phone;
  bool? isDefault;
  double? latitude;
  double? longitude;
  int? placeId;

  AddressRequest(
      {this.userId,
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
        this.placeId});

  AddressRequest.fromJson(Map<String, dynamic> json) {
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
    return data;
  }
}