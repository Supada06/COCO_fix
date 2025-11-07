// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:intl/intl.dart';
// import 'package:mongo_dart/mongo_dart.dart';
// import '../model/import_model.dart';
// import '../dbHelper.dart/mongo_server.dart';

// class ImportCountRepository {
//   static late Db _db;
//   static late DbCollection countsProductCollection;
//   static late DbCollection importCollection;
//   static late DbCollection productsCollection;

//   static Future<void> openConnection() async {
//     _db = await Db.create(MONGO_CONN_URL);
//     await _db.open();
//     countsProductCollection = _db.collection('counts_products');
//     importCollection = _db.collection('import_products');
//     productsCollection = _db.collection('products');
//   }

//   static Future<void> closeConnection() async {
//     await _db.close();
//   }

//   static Future<List<Map<String, dynamic>>>
//       compareLatestProductImports() async {
//     try {
//       final importAggregationPipeline = [
//         {
//           '\$sort': {'ImportDate': -1}
//         },
//         {
//           '\$group': {
//             '_id': '\$Product_ID',
//             'latestImportCount': {'\$first': '\$Count'}
//           }
//         },
//         {
//           '\$lookup': {
//             'from': 'products',
//             'localField': '_id',
//             'foreignField': 'Product_ID',
//             'as': 'product'
//           }
//         },
//         {'\$unwind': '\$product'},
//         {
//           '\$project': {
//             'productName': '\$product.NameProduct',
//             'latestImportCount': 1
//           }
//         },
//         {
//           '\$sort': {
//             '_id': 1 // เรียงลำดับไอดีสินค้าจากน้อยไปมาก
//           }
//         }
//       ];

//       final List<Map<String, dynamic>> importData = await importCollection
//           .aggregateToStream(importAggregationPipeline)
//           .toList();

//       return importData;
//     } catch (e) {
//       print('Error comparing latest product imports: $e');
//       return [];
//     }
//   }

//   Future<void> updateLatestImportData(
//       int employeeId, int productId, String importDate, int importCount) async {
//     try {
//       await openConnection();

//       final formattedDate =
//           DateFormat('yyyy-MM-dd').format(importDate as DateTime);

//       final latestData = {
//         'Employee_ID': employeeId,
//         'Product_ID': productId,
//         'ImportDate': formattedDate,
//         'Count': importCount,
//       };

//       final selector = where.eq('Product_ID', productId);
//       final dataToUpdate = {'\$set': latestData};

//       await importCollection.updateOne(selector, dataToUpdate);
//       print('Successfully updated latest import data');
//     } catch (e) {
//       print('Error updating latest import data: $e');
//     } finally {
//       await closeConnection();
//     }
//   }
// }

// final countProvider = Provider<ImportCountRepository>((ref) {
//   return ImportCountRepository();
// });
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import '../dbHelper.dart/mongo_server.dart';
import 'package:mongo_dart/mongo_dart.dart';
import '../model/stock_model.dart';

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

  static Future<List<StockResponse>> getData() async {
    try {
      final arrData = await countsProductCollection.find().toList();
      // print('Data from the database: $arrData');
      final List<StockResponse> products =
          arrData.map((data) => StockResponse.fromJson(data)).toList();
      return products;
    } catch (e) {
      // print('Error getting data from the database: $e');
      return [];
    }
  }

  static Future<Map<String, dynamic>?> getProductStock(int productId) async {
    try {
      final productQuery = where.eq('Product_ID', productId);
      final productData = await productsCollection.findOne(productQuery);

      if (productData != null) {
        // Aggregate Pipeline สำหรับหาข้อมูลสินค้าในคอลเลกชัน countsProductCollection
        final countAggregationPipeline = [
          {
            '\$match': {
              'Product_ID': productId,
            }
          },
          {
            '\$sort': {
              'CountDate': -1
            } // เรียงข้อมูลตาม CountDate จากมากไปน้อย (ล่าสุดไปเก่า)
          },
          {
            '\$limit': 1 // เลือกข้อมูลเพียง 1 รายการ (ข้อมูลสินค้าล่าสุด)
          }
        ];

        // Aggregate Pipeline สำหรับหาข้อมูลการนำเข้าสินค้าในคอลเลกชัน importCollection
        final importAggregationPipeline = [
          {
            '\$match': {
              'Product_ID': productId,
            }
          },
          {
            '\$sort': {
              'ImportDate': -1
            } // เรียงข้อมูลตาม ImportDate จากมากไปน้อย (ล่าสุดไปเก่า)
          },
          {
            '\$limit':
                1 // เลือกข้อมูลเพียง 1 รายการ (ข้อมูลการนำเข้าสินค้าล่าสุด)
          }
        ];
        final saleAggregationPipeline = [
          {
            '\$match': {
              'Product_ID': productId,
            }
          },
          {
            '\$sort': {
              'Order_Date': -1
            } // เรียงข้อมูลตาม ImportDate จากมากไปน้อย (ล่าสุดไปเก่า)
          },
          {
            '\$limit':
                1 // เลือกข้อมูลเพียง 1 รายการ (ข้อมูลการนำเข้าสินค้าล่าสุด)
          }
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

        if (countData.isNotEmpty) {
          final productName = productData['NameProduct'] ?? "Unknown";
          final remaining = countData.first['remaining'];
          final countSell = countData.first['Count_sell'];
          final expire = countData.first['expire'];
          final importCount =
              importData.isNotEmpty ? importData.first['Count'] : 0;
          final saleCount =
              saleData.isNotEmpty ? saleData.first['Total_Amount'] : 0;

          final Map<String, dynamic> result = {
            'productName': productName,
            'Count_sell': countSell,
            'expire': expire,
            'Count': importCount,
            'Total_Amount': saleCount,
            'remaining': remaining,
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
            'productName': productName,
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
}

final countStockProvider = Provider<StockCountRepository>((ref) {
  return StockCountRepository();
});
