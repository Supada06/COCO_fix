// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

StockResponse welcomeFromJson(String str) =>
    StockResponse.fromJson(json.decode(str));

String welcomeToJson(StockResponse data) => json.encode(data.toJson());

class StockResponse {
  int Employee_ID;
  int Product_ID;
  String CountDate;
  int Count_sell;
  int expire;
  String remaining;
  String productName;

  StockResponse({
    required this.Employee_ID,
    required this.Product_ID,
    required this.CountDate,
    required this.Count_sell,
    required this.expire,
    required this.remaining,
    required this.productName,
  });

  factory StockResponse.fromJson(Map<String, dynamic> json) => StockResponse(
        Employee_ID: json["Employee_ID"],
        Product_ID: json["Product_ID"],
        CountDate: json["CountDate"],
        Count_sell: json["Count_sell"],
        expire: json["expire"],
        remaining: json["remaining"],
        productName: json['productName'],
      );

  Map<String, dynamic> toJson() => {
        "Employee_ID": Employee_ID,
        "Product_ID": Product_ID,
        "CountDate": CountDate,
        "Count_sell": Count_sell,
        "expire": expire,
        "remaining": remaining,
        "productName": productName,
      };
}
