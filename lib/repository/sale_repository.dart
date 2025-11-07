import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mongo_dart/mongo_dart.dart';
import '../dbHelper.dart/mongo_server.dart';

class SaleRepository {
  static late DbCollection saleCollection;

  Future<void> saveSale({
    required List<Map<String, dynamic>> scannedProducts,
    required int employeeId,
    required String paymentMethod,
  }) async {
    try {
      final db = await Db.create(MONGO_CONN_URL);
      await db.open();
      saleCollection = db.collection('sales_orders');
      final weatherData = await getWeatherData();
      final temperature = weatherData['temperature'];
      final formattedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
      final timeStamp = DateFormat('HH:mm').format(DateTime.now());

      // Map to store the quantity of each product based on its barcode
      Map<String, int> productCounts = {};

      // Populate productCounts map
      for (var product in scannedProducts) {
        final barcode = product['Barcode'] as String;
        productCounts[barcode] = (productCounts[barcode] ?? 0) + 1;
      }

      Set<String> processedBarcodes = {}; // เก็บรหัสบาร์โค้ดที่ถูกบันทึกไปแล้ว

      for (var product in scannedProducts) {
        final barcode = product['Barcode'] as String;

        // ตรวจสอบว่าข้อมูลสินค้านี้ถูกบันทึกไปแล้วหรือไม่
        if (processedBarcodes.contains(barcode)) {
          continue; // ข้ามการบันทึกถ้าข้อมูลสินค้าซ้ำซ้อน
        }

        processedBarcodes.add(barcode); // เพิ่มรหัสบาร์โค้ดเข้าไปในเซ็ต

        final productData =
            await db.collection('products').findOne({'Barcode': barcode});
        final productId = productData?['Product_ID'];

        if (productId == null) continue;

        final saleData = {
          'Employee_ID': employeeId,
          'Product_ID': productId,
          'Order_Date': formattedDate,
          'Total_Amount': productCounts[barcode] ?? 1,
          'Time_Stamp': timeStamp,
          'Payment_Methods': paymentMethod,
          'Temperature': temperature,
        };

        // Insert new sale data
        await saleCollection.insert(saleData);
      }

      await db.close();
    } catch (e) {
      print('Error saving sale data: $e');
    }
  }

  Future<Map<String, dynamic>> getWeatherData() async {
    final weatherURL =
        'https://api.openweathermap.org/data/2.5/weather?lat=13.91301&lon=100.49883&appid=8996956bada63816da0df68bbf3a1c84&units=metric';
    try {
      final response = await http.get(Uri.parse(weatherURL));
      final weatherData = json.decode(response.body);
      return {
        'temperature': weatherData['main']['temp'],
        'rain': weatherData['weather'][0]['main'] == 'Rain' ? 1 : 0,
      };
    } catch (error) {
      print('Error fetching weather data: $error');
      throw error;
    }
  }
}

final saveSaleProvider = Provider<SaleRepository>((ref) {
  return SaleRepository();
});
