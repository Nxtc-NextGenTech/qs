class UserModel {
  String? id;
  String? token;
  String? password;
  String? email;
  String? name;

  UserModel({this.id, this.token, this.password, this.email, this.name});

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    token = json['token'];
    password = json['password'];
    email = json['email'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["_id"] = id;
    data['token'] = token;
    data['password'] = password;
    data['email'] = email;
    data['name'] = name;
    return data;
  }
}
