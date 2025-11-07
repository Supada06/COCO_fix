// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

ProductResponse welcomeFromJson(String str) =>
    ProductResponse.fromJson(json.decode(str));

String welcomeToJson(ProductResponse data) => json.encode(data.toJson());

class ProductResponse {
  int productId;
  int categoryId;
  int typeId;
  String barcode;
  String nameProduct;
  int pricePrduct;
  int v;
  String? imageProduct;
  int countSell;
  int count;
  int totalAmount;
  String remaining;

  ProductResponse({
    required this.productId,
    required this.categoryId,
    required this.typeId,
    required this.barcode,
    required this.nameProduct,
    required this.pricePrduct,
    required this.v,
    required this.imageProduct,
    required this.countSell,
    required this.count,
    required this.totalAmount,
    required this.remaining,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    return ProductResponse(
      productId: json["Product_ID"] is int ? json["Product_ID"] : 0,
      categoryId: json["Category_ID"] is int ? json["Category_ID"] : 0,
      typeId: json["Type_ID"] is int ? json["Type_ID"] : 0,
      barcode: (json["Barcode"] ?? "").toString(),
      nameProduct: ((json["NameProduct"] ?? "").toString()).trim().isNotEmpty
          ? ((json["NameProduct"] ?? "").toString()).trim()
          : 'Unknown Product',
      pricePrduct: json["PricePrduct"] is int
          ? json["PricePrduct"]
          : int.tryParse((json["PricePrduct"] ?? "0").toString()) ?? 0,
      v: json["__v"] is int ? json["__v"] : 0,
      imageProduct: json["ImageProduct"],
      countSell: json["Count_sell"] is int ? json["Count_sell"] : 0,
      count: json["Count"] is int ? json["Count"] : 0,
      totalAmount: json["Total_Amount"] is int ? json["Total_Amount"] : 0,
      remaining: (json["remaining"] ?? "").toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        "Product_ID": productId,
        "Category_ID": categoryId,
        "Type_ID": typeId,
        "Barcode": barcode,
        "NameProduct": nameProduct,
        "PricePrduct": pricePrduct,
        "__v": v,
        "ImageProduct": imageProduct,
        "Count_sell": countSell,
        "Count": count,
        "Total_Amount": totalAmount,
        "remaining": remaining,
      };
}
