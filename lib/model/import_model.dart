class ImportModel {
  final int Employee_ID;
  final int Product_ID;
  final DateTime ImportDate;
  final int Count;
  String? productName;

  ImportModel({
    required this.Employee_ID,
    required this.Product_ID,
    required this.ImportDate,
    required this.Count,
    this.productName,
  });

  factory ImportModel.fromJson(Map<String, dynamic> json) {
    return ImportModel(
      Employee_ID: json['Employee_ID'] as int,
      Product_ID: json['Product_ID'] as int,
      ImportDate: json['ImportDate'] is DateTime
          ? json['ImportDate'] as DateTime
          : DateTime.parse(json['ImportDate'] as String),
      Count: json['Count'] as int,
      productName: json['productName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Employee_ID': Employee_ID,
      'Product_ID': Product_ID,
      'ImportDate':
          ImportDate.toIso8601String(), // Ensure date is formatted correctly
      'Count': Count,
      'productName': productName,
    };
  }
}
