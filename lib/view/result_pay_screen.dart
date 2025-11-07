// import 'package:coco_store_mobile/view/pay.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter/services.dart';
// import '../repository/products_repository.dart';
// import '../view/main_screen.dart';

// class ResultPaymentScreen extends StatelessWidget {
//   final List<Map<String, dynamic>> scannedProducts;
//   final int? selectedPaymentMethod;
//   final double totalPrice;
//   final List<Map<String, dynamic>> productList;

//   const ResultPaymentScreen({
//     required this.scannedProducts,
//     required this.selectedPaymentMethod,
//     required this.totalPrice,
//     required this.productList,
//     Key? key,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     // Use a map to store the first occurrence of each product
//     Map<String, Map<String, dynamic>> firstOccurrenceProducts = {};

//     for (final product in productList) {
//       final String productName = product['NameProduct'];

//       if (!firstOccurrenceProducts.containsKey(productName)) {
//         firstOccurrenceProducts[productName] = product;
//       }
//     }

//     return Scaffold(
//       appBar: AppBar(
//         toolbarHeight: 80,
//         title: Text(
//           'ชำระเงิน',
//           style: GoogleFonts.notoSansThai(
//             color: Color.fromARGB(255, 32, 32, 32),
//             fontSize: 20,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         backgroundColor: Colors.white,
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Padding(
//             padding: EdgeInsets.only(left: 10),
//             child: Icon(Icons.arrow_back_ios_rounded, size: 30),
//           ),
//           tooltip: 'Back to StartPage',
//           color: Color.fromARGB(255, 17, 1, 1),
//           onPressed: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) {
//               return MainScreen();
//             }));
//           },
//         ),
//         systemOverlayStyle: SystemUiOverlayStyle.light,
//         elevation: 1.0,
//       ),
//       body: ListView(
//         physics: ClampingScrollPhysics(),
//         shrinkWrap: true,
//         children: [
//           Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               for (final product in firstOccurrenceProducts.values)
//                 Padding(
//                   padding: EdgeInsets.only(right: 20, left: 20),
//                   child: Text(
//                     '${product['NameProduct']}: ${product['PriceProduct']} x ${product['count']}',
//                   ),
//                 ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 20),
//                     child: SizedBox(
//                       width: 280,
//                       height: 50,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10.0),
//                           ),
//                           backgroundColor: Color(0xFF4E6C50),
//                         ),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (context) {
//                               return MainScreen();
//                             }),
//                           );
//                         },
//                         child: Text(
//                           'ดำเนินการต่อ',
//                           style: GoogleFonts.notoSansThai(
//                             fontSize: 22,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
