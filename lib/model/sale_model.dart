import 'dart:convert';

Sale welcomeFromJson(String str) => Sale.fromJson(json.decode(str));

String welcomeToJson(Sale data) => json.encode(data.toJson());

class Sale {
  final int employeeId;
  final int productId;
  final String orderDate;
  final int totalAmount;
  final int rain;
  final double weather;
  final String paymentMethod;

  Sale({
    required this.employeeId,
    required this.productId,
    required this.orderDate,
    required this.totalAmount,
    required this.rain,
    required this.weather,
    required this.paymentMethod,
  });

  factory Sale.fromJson(Map<String, dynamic> json) => Sale(
        employeeId: json["Product_ID"],
        productId: json["Category_ID"],
        orderDate: json["Type_ID"],
        totalAmount: json["Barcode"],
        rain: json["NameProduct"],
        weather: json["PricePrduct"],
        paymentMethod: json["ImageProduct"],
      );

  Map<String, dynamic> toJson() => {
        "Product_ID": employeeId,
        "Category_ID": productId,
        "Type_ID": orderDate,
        "Barcode": totalAmount,
        "NameProduct": rain,
        "PricePrduct": weather,
        "ImageProduct": paymentMethod,
      };
}
