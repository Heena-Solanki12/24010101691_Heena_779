class UserModel {
  num? id;
  String? name;
  String? email;
  String? role;
  String? phone;
  String? createdAt;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.role,
    this.phone,
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      phone: json['phone'],
      createdAt: json['createdAt'],
    );
  }
}