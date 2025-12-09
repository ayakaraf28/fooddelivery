class UserModel {
  String? username;
  String? email;
  String password;
  String? phone;

    UserModel({this.username, required this.password, this.phone , this.email});

UserModel.fromJSON(Map<String, dynamic> json)
:
username = json['name'] ?? '',
email = json['email'] ?? '',
password = json['password'] ?? '',
phone= json['phone'];

 Map<String, dynamic> toJson() {
    return {
      'name': username,
      'password': password,
      'email': email,
      'phone': phone,
    };
  }
}