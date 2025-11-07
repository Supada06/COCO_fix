// To parse this JSON data, do
//
//     final temperatures = temperaturesFromJson(jsonString);

import 'dart:convert';

LoginModel welcomeFromJson(String str) => LoginModel.fromJson(json.decode(str));

String welcomeToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  dynamic employeeId;
  String addressStaff;
  String idCard;
  String img;
  String name;
  String password;
  String telStaff;
  String username;
  int v;

  LoginModel({
    required this.employeeId,
    required this.addressStaff,
    required this.idCard,
    required this.img,
    required this.name,
    required this.password,
    required this.telStaff,
    required this.username,
    required this.v,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        employeeId: json["Employee_ID"],
        addressStaff: json["Address_Staff"],
        idCard: json["ID_Card"],
        img: json["IMG"],
        name: json["Name"],
        password: json["Password"],
        telStaff: json["Tel_Staff"],
        username: json["Username"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "Employee_ID": employeeId,
        "Address_Staff": addressStaff,
        "ID_Card": idCard,
        "IMG": img,
        "Name": name,
        "Password": password,
        "Tel_Staff": telStaff,
        "Username": username,
        "__v": v,
      };
}
