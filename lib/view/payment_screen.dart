// // ignore_for_file: prefer_const_constructors

// import 'package:coco_store_mobile/widget/scanBar_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'finish_cash_screen.dart';
// import 'main_screen.dart';

// class PaymentScreens extends ConsumerStatefulWidget {
//   final int employeeId; // เพิ่มตัวแปร employeeId
//   final Map<String, dynamic>? dataProduct;

//   const PaymentScreens(
//       {Key? key, required this.dataProduct, required this.employeeId})
//       : super(key: key);

//   @override
//   ConsumerState<PaymentScreens> createState() => _CartScreensState();
// }

// class _CartScreensState extends ConsumerState<PaymentScreens> {
//   int? selectedValue;
//   int? selectedValue2;
//   List<Map<String, dynamic>> scannedProducts = [];

//   void addScannedProduct(Map<String, dynamic> dataProduct) {
//     setState(() {
//       scannedProducts.add(dataProduct);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           toolbarHeight: 80, //ความสูงของappbar
//           title: Text(
//             'ชำระเงิน',
//             style: GoogleFonts.notoSansThai(
//                 color: Color.fromARGB(255, 32, 32, 32),
//                 fontSize: 25,
//                 fontWeight: FontWeight.w500),
//           ),
//           backgroundColor: Colors.white,
//           centerTitle: true,
//           leading: IconButton(
//             icon: const Padding(
//               padding: EdgeInsets.only(left: 10),
//               child: Icon(Icons.arrow_back_ios_rounded, size: 30),
//             ), //west_rounded
//             tooltip: 'Back to StartPage',
//             color: Color.fromARGB(255, 17, 1, 1),
//             onPressed: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context) {
//                 return MainScreen(
//                   employeeId: widget.employeeId,
//                 );
//               }));
//             },
//           ),
//           systemOverlayStyle: SystemUiOverlayStyle.light, //iconbattery phone
//           elevation: 1.0,
//         ),
//         body: SafeArea(
//             child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10),
//                     child: Stack(
//                       alignment: Alignment.centerLeft,
//                       children: [
//                         SizedBox(
//                           width: 350,
//                           height: 45,
//                           child: Container(
//                             decoration: ShapeDecoration(
//                                 color: Color(0xFFD1DEB6),
//                                 shape: ContinuousRectangleBorder(
//                                     borderRadius: BorderRadius.circular(10))),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(left: 10),
//                           child: Text(
//                             'รายการสินค้า',
//                             style: GoogleFonts.notoSansThai(fontSize: 23),
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               Column(children: [
//                 Padding(
//                   padding: EdgeInsets.only(top: 20, left: 20, right: 20),
//                   child: SizedBox(
//                     width: double.infinity,
//                     child: Card(
//                       child: Wrap(
//                         children: [
//                           ListView.builder(
//                             shrinkWrap: true,
//                             itemCount: scannedProducts.length,
//                             itemBuilder: (context, index) {
//                               final product = scannedProducts[index];
//                               return ConstrainedBox(
//                                   constraints:
//                                       const BoxConstraints(maxHeight: 200),
//                                   child: Stack(children: [
//                                     Container(
//                                       decoration: ShapeDecoration(
//                                           color: Color.fromARGB(
//                                               255, 167, 186, 129),
//                                           shape: ContinuousRectangleBorder(
//                                               borderRadius:
//                                                   BorderRadius.circular(10))),
//                                       height: 40,
//                                       width: 30,
//                                       child: Padding(
//                                         padding: const EdgeInsets.all(10.0),
//                                         child: Image.network(
//                                           '${product['ImageProduct'] ?? 'No Product'}',
//                                         ),
//                                       ),
//                                     ),
//                                   ]));
//                             },
//                           ),
//                           // ConstrainedBox(
//                           //   constraints: const BoxConstraints(maxHeight: 200),
//                           //   child: Stack(children: [
//                           //     Container(
//                           //       decoration: ShapeDecoration(
//                           //           color: Color.fromARGB(255, 167, 186, 129),
//                           //           shape: ContinuousRectangleBorder(
//                           //               borderRadius:
//                           //                   BorderRadius.circular(10))),
//                           //       height: 40,
//                           //       width: 30,
//                           //       child: Padding(
//                           //         padding: const EdgeInsets.all(10.0),
//                           //         child: Image.network(
//                           //           '${widget.dataProduct?['ImageProduct'] ?? 'No Product'}',
//                           //         ),
//                           //       ),
//                           //     ),
//                           //     // ListTile(
//                           //     //   leading:
//                           //     //       Image.network(product['ImageProduct']),
//                           //     //   title: Text(product['NameProduct']),
//                           //     //   subtitle:
//                           //     //       Text('฿${product['PriceProduct']}'),
//                           //     // );
//                           //   ]),
//                           // ),
//                           // Wrap(
//                           //   spacing: double.infinity,
//                           //   children: [
//                           //     Padding(
//                           //       padding: const EdgeInsets.only(
//                           //           left: 15, right: 20, top: 10),
//                           //       child: Text(
//                           //         '${widget.dataProduct?['NameProduct'] ?? 'No Product'}',
//                           //         style: GoogleFonts.notoSansThai(
//                           //           fontSize: 20,
//                           //           fontWeight: FontWeight.w500,
//                           //           color: Color(0xFF362706),
//                           //         ),
//                           //       ),
//                           //     ),
//                           //     Padding(
//                           //         padding: const EdgeInsets.only(
//                           //             left: 15, right: 20),
//                           //         child: Text(
//                           //           '฿${widget.dataProduct?['PriceProduct'].toString()}',
//                           //           style: GoogleFonts.notoSansThai(
//                           //             fontSize: 25,
//                           //             fontWeight: FontWeight.w500,
//                           //             color: Color.fromARGB(255, 37, 53, 38),
//                           //           ),
//                           //         )),
//                           //   ],
//                           // ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(top: 20),
//                       child: SizedBox(
//                         width: 280,
//                         height: 50,
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10.0),
//                             ),
//                             backgroundColor: Color(0xFF909290),
//                           ),
//                           onPressed: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) {
//                               return ScanBarcodeWidget(
//                                 employeeId: widget.employeeId,
//                               );
//                             }));
//                           },
//                           child: Text(
//                             'เพิ่มสินค้า',
//                             style: GoogleFonts.notoSansThai(
//                               fontSize: 22, // ปรับขนาดตรงนี้
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ]),
//               const Divider(
//                 indent: 20,
//                 thickness: 1,
//                 endIndent: 5,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10),
//                     child: Stack(
//                       alignment: Alignment.centerLeft,
//                       children: [
//                         SizedBox(
//                           width: 350,
//                           height: 45,
//                           child: Container(
//                             decoration: ShapeDecoration(
//                                 color: Color(0xFFD1DEB6),
//                                 shape: ContinuousRectangleBorder(
//                                     borderRadius: BorderRadius.circular(10))),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(left: 10),
//                           child: Text(
//                             'วิธีชำระเงิน',
//                             style: GoogleFonts.notoSansThai(fontSize: 23),
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ), //west_roundedลุกศร
//               Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Column(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(left: 20),
//                       child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Wrap(
//                               children: [
//                                 Icon(
//                                   Icons.monetization_on_rounded,
//                                   size: 30,
//                                 ),
//                                 Padding(
//                                   padding: EdgeInsets.only(left: 20),
//                                   child: Text(
//                                     'เงินสด',
//                                     style: GoogleFonts.notoSansThai(
//                                       fontSize: 22, //ปรับขนาดตรงนี้
//                                       color: Colors.black,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Column(
//                               children: [
//                                 Radio(
//                                   value: 1,
//                                   groupValue: selectedValue,
//                                   activeColor: const Color(0xFF4E6C50),
//                                   onChanged: (value) {
//                                     setState(() {
//                                       selectedValue2 = value;
//                                     });
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ]
//                           //assured_workload_rounded,
//                           ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 20, top: 20),
//                       child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Wrap(
//                               children: [
//                                 Icon(
//                                   Icons.account_balance_rounded,
//                                   size: 30,
//                                 ),
//                                 Padding(
//                                   padding: EdgeInsets.only(left: 20),
//                                   child: Text(
//                                     'โอนจ่าย',
//                                     style: GoogleFonts.notoSansThai(
//                                       fontSize: 22, //ปรับขนาดตรงนี้
//                                       color: Colors.black,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Column(
//                               children: [
//                                 Radio(
//                                   value: 1,
//                                   groupValue: selectedValue,
//                                   activeColor: const Color(0xFF4E6C50),
//                                   onChanged: (value) {
//                                     setState(() {
//                                       selectedValue = value;
//                                     });
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ]
//                           //assured_workload_rounded,
//                           ),
//                     ),
//                   ],
//                 ),
//               ),
//               const Divider(
//                 indent: 20,
//                 thickness: 1,
//                 endIndent: 5,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10),
//                     child: Stack(
//                       alignment: Alignment.centerLeft,
//                       children: [
//                         SizedBox(
//                           width: 350,
//                           height: 45,
//                           child: Container(
//                             decoration: ShapeDecoration(
//                                 color: Color(0xFFD1DEB6),
//                                 shape: ContinuousRectangleBorder(
//                                     borderRadius: BorderRadius.circular(10))),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(left: 10),
//                           child: Text(
//                             'ยอดที่ต้องชำระ',
//                             style: GoogleFonts.notoSansThai(fontSize: 23),
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(
//                 height: 100,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(
//                         left: 20,
//                       ),
//                       child: Text(
//                         'ยอดรวมทั้งหมด',
//                         style: GoogleFonts.notoSansThai(fontSize: 22),
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(
//                         right: 20,
//                       ),
//                       child: Text(
//                         '35 บาท',
//                         style: GoogleFonts.notoSansThai(
//                           fontSize: 25,
//                           fontWeight: FontWeight.w500,
//                           color: Color.fromARGB(255, 37, 53, 38),
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         )),
//         bottomNavigationBar: BottomAppBar(
//           height: 180,
//           child: Container(
//             width: double.infinity,
//             height: 180, // ปรับความสูงของ Container
//             padding: EdgeInsets.symmetric(horizontal: 20),
//             child: Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(top: 30, left: 10),
//                       child: Text(
//                         'ราคา',
//                         style: GoogleFonts.notoSansThai(
//                           fontSize: 25, //ปรับขนาดตรงนี้
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(top: 30, right: 10),
//                       child: Text(
//                         '00.00 บาท',
//                         style: GoogleFonts.notoSansThai(
//                           fontSize: 25,
//                           fontWeight: FontWeight.w500, // ปรับขนาดตรงนี้
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(top: 20),
//                       child: SizedBox(
//                         width: 280,
//                         height: 50,
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10.0),
//                             ),
//                             backgroundColor: Color(0xFF4E6C50),
//                           ),
//                           onPressed: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) {
//                               return FinishScreen(
//                                 employeeId: widget.employeeId,
//                               );
//                             }));
//                           },
//                           child: Text(
//                             'ดำเนินการต่อ',
//                             style: GoogleFonts.notoSansThai(
//                               fontSize: 22, // ปรับขนาดตรงนี้
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ));
//   }
// }
