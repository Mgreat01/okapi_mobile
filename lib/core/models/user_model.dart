class UserModel {
  int? id;
  String? name; // Laravel utilise 'name'
  String? email;
  String? phone;
  String? address;
  String? avatar;
  String? token;

  UserModel({this.id, this.name, this.email, this.phone, this.address, this.avatar, this.token});

  factory UserModel.fromJson(Map<String, dynamic> json, {String? token}) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
      avatar: json['avatar'],
      token: token,
    );
  }

  Map<String, dynamic> toJson() => {
    "name": name,
    "email": email,
    "phone": phone,
    "address": address,
  };
}