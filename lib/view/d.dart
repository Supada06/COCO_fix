// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:intl/intl.dart';
// import '../model/checked_model.dart';
// import '../model/products.dart';
// import '../model/stock_model.dart';
// import '../repository/stock_reprository.dart';

// class DateEXPWidget extends ConsumerStatefulWidget {
//   final ProductResponse data;
//   final int index;

//   const DateEXPWidget({
//     required this.data,
//     required this.index,
//   });

//   @override
//   ConsumerState<DateEXPWidget> createState() => _ImportCardWidgetState();
// }

// class _ImportCardWidgetState extends ConsumerState<DateEXPWidget> {
//   static const double textSize18 = 18.0;

//   late Future<Map<String, dynamic>?> _productStockFuture;

//   @override
//   void initState() {
//     super.initState();
//     _productStockFuture = _fetchProductStock();
//   }

//   Future<Map<String, dynamic>?> _fetchProductStock() async {
//     final stockResponse = await StockCountRepository.getProductStockWithExpiry(
//         widget.data.productId.toInt());
//     return stockResponse;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Card(
//         elevation: 3,
//         color: Colors.white,
//         child: Column(
//           children: [
//             FutureBuilder<Map<String, dynamic>?>(
//               future: _productStockFuture,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return Center(
//                       child: CircularProgressIndicator(
//                     color: Color(0xFF4E6C50),
//                   ));
//                 }

//                 if (snapshot.hasError) {
//                   return Text('Error: ${snapshot.error}');
//                 }

//                 final productName = snapshot.data?['NameProduct'] ?? 'Unknown';
//                 final importDate = snapshot.data?['ImportDate'];
//                 final remainingDaysToExpire =
//                     snapshot.data?['RemainingDaysToExpire'] as int?;

//                 return Column(
//                   children: [
//                     Text(
//                       'สินค้า $productName ที่นำเข้าเมื่อวันที่ $importDate จะหมดอายุในอีก $remainingDaysToExpire วัน',
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   ],
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
