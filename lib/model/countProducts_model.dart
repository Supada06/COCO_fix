class CountProducts {
  int employeeId;
  int productId;
  DateTime countDate;
  int countSell;
  int expire;
  String remaining;

  CountProducts({
    required this.employeeId,
    required this.productId,
    required this.countDate,
    required this.countSell,
    required this.expire,
    required this.remaining,
  });

  factory CountProducts.fromJson(Map<String, dynamic> json) => CountProducts(
        employeeId: json["Employee_ID"],
        productId: json["Product_ID"],
        countDate: DateTime.parse(json["CountDate"]),
        countSell: json["Count_sell"],
        expire: json["expire"],
        remaining: json["remaining"],
      );

  Map<String, dynamic> toJson() => {
        "Employee_ID": employeeId,
        "Product_ID": productId,
        "CountDate":
            "${countDate.year.toString().padLeft(4, '0')}-${countDate.month.toString().padLeft(2, '0')}-${countDate.day.toString().padLeft(2, '0')}",
        "Count_sell": countSell,
        "expire": expire,
        "remaining": remaining,
      };
}
