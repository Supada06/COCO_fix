import '../model/productModel.dart';

class ProductController {
  // ฟังก์ชันสำหรับกรองสินค้าที่ไม่ต้องการแสดงผล
  List<ProductModel> filterProducts(List<ProductModel> products) {
    return products.where((product) {
      return product.countSell > 0 || product.remaining.isNotEmpty;
    }).toList();
  }
}
