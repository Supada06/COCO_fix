import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import '../dbHelper.dart/mongo_server.dart';
import 'package:mongo_dart/mongo_dart.dart';
import '../model/stock_model.dart';
import 'dart:convert';

class StockCountRepository {
  static late Db _db;
  static late DbCollection countsProductCollection;
  static late DbCollection productsCollection;
  static late DbCollection importCollection;
  static late DbCollection saleCollection;

  static Future<void> openConnection() async {
    _db = await Db.create(MONGO_CONN_URL);
    await _db.open();
    countsProductCollection = _db.collection('counts_products');
    importCollection = _db.collection('import_products');
    productsCollection = _db.collection('products');
    saleCollection = _db.collection('sales_orders');
  }

  static Future<void> closeConnection() async {
    await _db.close();
  }

  // static Future<List<StockResponse>> getData() async {
  //   try {
  //     final arrData = await countsProductCollection.find().toList();
  //     // print('Data from the database: $arrData');
  //     final List<StockResponse> products =
  //         arrData.map((data) => StockResponse.fromJson(data)).toList();
  //     return products;
  //   } catch (e) {
  //     // print('Error getting data from the database: $e');
  //     return [];
  //   }
  // }

  static Future<Map<String, dynamic>?> getProductStock(int productId) async {
    try {
      final productQuery = where.eq('Product_ID', productId);
      final productData = await productsCollection.findOne(productQuery);

      if (productData != null) {
        final countAggregationPipeline = [
          {
            '\$match': {
              'Product_ID': productId,
            }
          },
          {
            '\$sort': {'CountDate': -1}
          },
          {'\$limit': 1}
        ];

        final importAggregationPipeline = [
          {
            '\$match': {
              'Product_ID': productId,
              'ImportDate': {
                '\$gte': DateFormat('yyyy-MM-dd').format(DateTime.now())
              }
            }
          },
          {
            '\$sort': {'ImportDate': -1}
          },
          {'\$limit': 1}
        ];
        final saleAggregationPipeline = [
          {
            '\$match': {
              'Product_ID': productId,
              'Order_Date': {
                '\$gte': DateFormat('yyyy-MM-dd').format(DateTime.now())
              }
            }
          },
          {
            '\$sort': {'Order_Date': -1}
          },
          {'\$limit': 1}
        ];
        final countData = await countsProductCollection
            .aggregateToStream(countAggregationPipeline)
            .toList();
        final importData = await importCollection
            .aggregateToStream(importAggregationPipeline)
            .toList();

        final saleData = await saleCollection
            .aggregateToStream(saleAggregationPipeline)
            .toList();

        // If we have count data, return the latest stock info. Otherwise,
        // still return a minimal result (including product name) so the UI
        // can show the product name instead of the "Name Not Available"
        // placeholder. This avoids showing the placeholder when there is no
        // counts_products record yet for the product.
        final productName = productData['NameProduct'] ?? "Unknown";

        if (countData.isNotEmpty) {
          final remaining = countData.first['remaining'];
          final countSell = countData.first['Count_sell'];

          final expire = countData.first['expire'] ??
              DateFormat('yyyy-MM-dd').format(DateTime.now());
          final importCount =
              importData.isNotEmpty ? importData.first['Count'] : 0;
          final saleCount =
              saleData.isNotEmpty ? saleData.first['Total_Amount'] : 0;

          final Map<String, dynamic> result = {
            'NameProduct': productName,
            'Count_sell': countSell,
            'expire': expire,
            'Count': importCount,
            'Total_Amount': saleCount,
            'remaining': remaining,
            'ExpirationTime':
                importData.isNotEmpty ? importData.first['ExpirationTime'] : '',
            'ImportDate':
                importData.isNotEmpty ? importData.first['ImportDate'] : '',
          };

          print('Product Stock Result: $result');
          return result;
        } else {
          // No counts_products entry yet: return defaults but include product name.
          final Map<String, dynamic> result = {
            'NameProduct': productName,
            'Count_sell': 0,
            'expire': 0,
            'Count': importData.isNotEmpty ? importData.first['Count'] : 0,
            'Total_Amount':
                saleData.isNotEmpty ? saleData.first['Total_Amount'] : 0,
            'remaining': 0,
            'ExpirationTime':
                importData.isNotEmpty ? importData.first['ExpirationTime'] : '',
            'ImportDate':
                importData.isNotEmpty ? importData.first['ImportDate'] : '',
          };

          print('Product Stock Result (defaults): $result');
          return result;
        }
      } else {
        print('Product with ID $productId not found');
        return null;
      }
    } catch (e) {
      print('Error getting product stock: $e');
      return null;
    }
  }

  static Future<Map<String, dynamic>?> getImportProduct(int productId) async {
    try {
      final productQuery = where.eq('Product_ID', productId);
      final productData = await productsCollection.findOne(productQuery);

      if (productData != null) {
        final countQuery = where.eq('Product_ID', productId);
        final countData = await countsProductCollection.findOne(countQuery);

        if (countData != null) {
          final productName = productData['NameProduct'] ?? "Unknown";
          final importCount = countData['Count'];

          final Map<String, dynamic> result = {
            'NameProduct': productName,
            'Count': importCount,
          };

          return result;
        } else {
          print('No stock data found for product with ID $productId');
          return null;
        }
      } else {
        print('Product with ID $productId not found');
        return null;
      }
    } catch (e) {
      print('Error getting product stock: $e');
      return null;
    }
  }

  static Future<void> updateOrInsertStockCount(
      int productId, int employeeId, int countSell, int expire, int remaining,
      {required String countDate}) async {
    try {
      final dateFormat = DateFormat('yyyy-MM-dd');
      final currentDate = DateTime.now();
      final formattedDate = dateFormat.format(currentDate);
      final countQuery = where
          .eq('Employee_ID', employeeId)
          .eq('Product_ID', productId)
          .eq('CountDate', formattedDate);
      final existingRecord = await countsProductCollection.findOne(countQuery);

      final stockData = {
        'Employee_ID': employeeId,
        'Product_ID': productId,
        'CountDate': formattedDate,
        'Count_sell': countSell,
        'expire': expire,
        'remaining': remaining,
      };
      print('data$stockData');
      if (existingRecord != null) {
        await countsProductCollection.update(countQuery, {'\$set': stockData});
      } else {
        await countsProductCollection.insert(stockData);
      }
    } catch (e) {
      print('Error updating or inserting stock count: $e');
    }
  }

  static Future<void> updateImport(
      int productId, int employeeId, int importCount,
      {required String ImportDate}) async {
    try {
      final dateFormat = DateFormat('yyyy-MM-dd');
      final currentDate = DateTime.now();
      final formattedDate = dateFormat.format(currentDate);
      final countQuery =
          where.eq('Product_ID', productId).eq('ImportDate', formattedDate);
      final existingRecord = await importCollection.findOne(countQuery);

      final stockData = {
        'Employee_ID': employeeId,
        'Count': importCount,
      };
      print('data$stockData');
      if (existingRecord != null) {
        await importCollection.update(countQuery, {'\$set': stockData});
      } else {
        print('Error   null : $stockData');
      }
    } catch (e) {
      print('Error updating or inserting stock count: $e');
    }
  }

  static Future<void> updateExp(int productId, int employeeId, int expireCount,
      {required String countDate}) async {
    try {
      final dateFormat = DateFormat('yyyy-MM-dd');
      final formattedDate = dateFormat.format(DateTime.parse(countDate));
      final countQuery =
          where.eq('Product_ID', productId).eq('CountDate', formattedDate);
      final existingRecord = await countsProductCollection.findOne(countQuery);

      final stockData = {
        'Employee_ID': employeeId,
        'expire': expireCount,
      };
      print('data$stockData');
      if (existingRecord != null) {
        await countsProductCollection.update(
            countQuery, modify.set('expire', expireCount));
      } else {
        await countsProductCollection.insert({
          ...stockData,
          'Product_ID': productId,
          'CountDate': formattedDate
        });
      }
    } catch (e) {
      print('Error updating or inserting stock count: $e');
    }
  }
}

final countStockProvider = Provider<StockCountRepository>((ref) {
  return StockCountRepository();
});
