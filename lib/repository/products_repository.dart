import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../dbHelper.dart/mongo_server.dart';
import 'package:mongo_dart/mongo_dart.dart';

import '../model/products.dart';
import 'barcode_repo.dart';

class ProductRepository {
  static late Db _db;
  static late DbCollection proCollection;

  static Future<void> openConnection() async {
    _db = await Db.create(MONGO_CONN_URL);
    await _db.open();
    proCollection = _db.collection('products');
  }

  static Future<void> closeConnection() async {
    await _db.close();
  }

  /// Get products from DB.
  /// If [includeHidden] is false (default) products marked with `IsHidden: true`
  /// will be excluded.
  static Future<List<ProductResponse>> getData(
      {bool includeHidden = false}) async {
    try {
      print('Opening database connection...');
      await openConnection();
      print('Connection opened, fetching data...');

      // Build query: exclude documents where IsHidden == true when includeHidden is false
      final selector = includeHidden
          ? <String, dynamic>{}
          : {
              'IsHidden': {'\$ne': true}
            };
      final arrData = await proCollection.find(selector).toList();
      print('Raw data from database: ${arrData.length} records found');
      print('First record: ${arrData.isNotEmpty ? arrData.first : "No data"}');

      final List<ProductResponse> products =
          arrData.map((data) => ProductResponse.fromJson(data)).toList();
      print('Converted to ${products.length} product objects');

      // พิมพ์ข้อมูลสินค้าทั้งหมดก่อนการกรอง
      print('All products before filtering:');
      for (var product in products) {
        print(
            'Product: ${product.nameProduct}, CountSell: ${product.countSell}, Count: ${product.count}, TotalAmount: ${product.totalAmount}, Remaining: ${product.remaining}');
      }

      // รายการสินค้าที่ไม่ต้องการแสดงผล
      final excludedProducts = [
        'กล้วยอบ',
        'ถั่วเหลืองอบเกลือ',
        'ถั่วต้มลายเสือ',
        'ป๊อปคอร์นขนาดใหญ่',
        'ป๊อปคอร์นขนาดกลาง',
        'ป๊อปคอร์นขนาดเล็ก',
        'มะพร้าวปั่น',
      ];

      // Filter products based on the condition
      // ปรับเงื่อนไขการกรองให้ยืดหยุ่นขึ้น
      final filteredProducts = products.where((product) {
        final isExcluded = excludedProducts.contains(product.nameProduct);
        final hasValidFields = product.countSell > 0 ||
            product.count > 0 ||
            product.totalAmount > 0 ||
            product.remaining.isNotEmpty;

        // อนุญาตให้แสดงสินค้าที่ไม่อยู่ใน excludedProducts แม้ว่าฟิลด์อื่น ๆ จะเป็น 0
        final isValid = !isExcluded && (hasValidFields || !hasValidFields);

        if (!isValid) {
          print('Filtered out product: ${product.nameProduct}');
        }
        return isValid;
      }).toList();

      await closeConnection();
      print('Connection closed');
      print('Filtered products count: ${filteredProducts.length}');
      return filteredProducts;
    } catch (e, stackTrace) {
      print('Error getting data from the database: $e');
      print('Stack trace: $stackTrace');
      await closeConnection();
      return [];
    }
  }

  /// Mark a product as hidden (set `IsHidden: true`) so it won't be returned by
  /// `getData()` unless `includeHidden` is set to true.
  static Future<bool> hideProduct(int productId) async {
    try {
      await openConnection();
      final res = await proCollection.update(
          where.eq('Product_ID', productId), modify.set('IsHidden', true));
      await closeConnection();
      return res['nModified'] != null || res['n'] != null;
    } catch (e) {
      print('Error hiding product $productId: $e');
      try {
        await closeConnection();
      } catch (_) {}
      return false;
    }
  }

  /// Un-hide a product (set `IsHidden: false` / remove flag).
  static Future<bool> unhideProduct(int productId) async {
    try {
      await openConnection();
      final res = await proCollection.update(
          where.eq('Product_ID', productId), modify.unset('IsHidden'));
      await closeConnection();
      return res['nModified'] != null || res['n'] != null;
    } catch (e) {
      print('Error unhiding product $productId: $e');
      try {
        await closeConnection();
      } catch (_) {}
      return false;
    }
  }

  Future<int> getProductCountFromDatabase(int productId) async {
    try {
      final aggregationResult = await proCollection.aggregateToStream([
        {
          '\$match': {
            'Product_ID': productId,
            'CountDate': {'\$eq': '2023-07-31'}
          }
        },
        {
          '\$group': {
            '_id': null,
            'remaining': {'\$sum': '\$remaining'}
          }
        }
      ]).toList();

      if (aggregationResult.isNotEmpty) {
        final remaining = aggregationResult.first['remaining'] ?? 0;
        return remaining;
      } else {
        return 0; // ถ้าไม่พบสินค้าในฐานข้อมูลให้คืนค่า 0
      }
    } catch (e) {
      throw Exception('Failed to get product count: $e');
    }
  }

  Future<Map<String, dynamic>?> getProductNameFromBarcode(
      String barcode) async {
    await ProductRepository.openConnection();

    try {
      final product = await proCollection.findOne({
        'Barcode': barcode,
      });
      return product;
    } catch (e) {
      print('Error fetching product: $e');
      return null;
    }
  }

  Future<int> getProductCountFromLastCountDate(int productId) async {
    try {
      final aggregationResult = await proCollection.aggregateToStream([
        {
          '\$match': {
            'Product_ID': productId,
          }
        },
        {
          '\$sort': {
            'CountDate': -1 // เรียงลำดับจากใหม่ที่สุดไปยังเก่าที่สุด
          }
        },
        {
          '\$limit': 1 // เลือกเฉพาะข้อมูลที่แรก (ล่าสุด)
        }
      ]).toList();

      if (aggregationResult.isNotEmpty) {
        final latestCount = aggregationResult.first;
        final remaining = latestCount['remaining'];

        print('Latest count remaining: $remaining');

        return remaining ?? 0;
      } else {
        return 0; // ถ้าไม่พบข้อมูลให้คืนค่า 0
      }
    } catch (e) {
      throw Exception('Failed to get product count from last count date: $e');
    }
  }

  // read(ChangeNotifierProvider<ScannedProducts> scannedProductsProvider) {}
}

final scannedProductsProvider = ChangeNotifierProvider<ScannedProducts>((ref) {
  return ScannedProducts();
});
final productProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});



// final scannedProductsProvider =
//     Provider<List<Map<String, dynamic>>>((ref) => []);
