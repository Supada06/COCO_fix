// // ignore_for_file: prefer_const_constructors

// import 'package:coco_store_mobile/repository/products_repository.dart';
// import 'package:coco_store_mobile/model/products.dart';
// import 'package:coco_store_mobile/view/main_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import '../model/countProducts_model.dart';
// import '../widget/btn_add_sale.dart';
// import 'pay.dart';

// class SalerScreen extends ConsumerStatefulWidget {
//   const SalerScreen({Key? key}) : super(key: key);

//   @override
//   ConsumerState<SalerScreen> createState() => _SalerScreenState();
// }

// class _SalerScreenState extends ConsumerState<SalerScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           toolbarHeight: 80, //ความสูงของappbar
//           title: Text(
//             'การขาย',
//             style: GoogleFonts.notoSansThai(
//                 color: Color.fromARGB(255, 32, 32, 32),
//                 fontSize: 20,
//                 fontWeight: FontWeight.w500),
//           ),
//           backgroundColor: Colors.white,
//           centerTitle: true,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back_ios_rounded, size: 30),
//             tooltip: 'Back to StartPage',
//             color: Color.fromARGB(255, 17, 1, 1),
//             onPressed: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context) {
//                 return MainScreen();
//               }));
//             },
//           ),
//           systemOverlayStyle: SystemUiOverlayStyle.light, //iconbattery phone
//           elevation: 1.0,
//         ),
//         body: SafeArea(
//             child: FutureBuilder(
//                 future: ProductRepository.openConnection()
//                     .then((_) => ProductRepository.getData()),
//                 builder: (context, AsyncSnapshot snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return Center(
//                       child: CircularProgressIndicator(
//                         color: Color(0xFF4E6C50),
//                       ),
//                     );
//                   } else {
//                     if (snapshot.hasData) {
//                       var totalData = snapshot.data.length;
//                       print("total" + totalData.toString());
//                       return ListView.builder(
//                         itemCount: snapshot.data.length,
//                         itemExtent: 250,
//                         itemBuilder: (context, index) {
//                           return createCard(snapshot.data[index]);
//                         },
//                       );
//                     } else {
//                       return Center(
//                         child: Text("No data"),
//                       );
//                     }
//                   }
//                 })),
//         //footer
//         bottomNavigationBar: BottomAppBar(
//           height: 180, // ปรับความสูงของ Container
//           child: Container(
//             width: double.infinity,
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
//                               return PaymentScreen(
//                                 scannedProducts: [],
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

//   Widget createCard(ProductResponse data) {
//     return Padding(
//       padding: const EdgeInsets.all(10.0),
//       child: Card(
//         elevation: 3,
//         color: Color.fromARGB(255, 255, 255, 255),
//         child: Row(
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(left: 10, right: 10),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Stack(
//                     children: [
//                       Container(
//                         height: 130,
//                         decoration: ShapeDecoration(
//                             color: Color(0xFFD1DEB6),
//                             shape: ContinuousRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10))),
//                         child: Image.network(
//                           data.imageProduct ?? '',
//                           // height: 80,
//                           width: 80,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Column(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(top: 20, bottom: 20),
//                   child: Wrap(
//                     crossAxisAlignment: WrapCrossAlignment.start,
//                     alignment: WrapAlignment.spaceBetween,
//                     children: [
//                       SizedBox(
//                         width: 160,
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(top: 20, right: 5),
//                               child: Text(
//                                 '${data.nameProduct}',
//                                 style: GoogleFonts.notoSansThai(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.w400,
//                                   color: Color(0xFF362706),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(
//                         width: 65,
//                         child: Column(
//                           children: [
//                             Padding(
//                               padding:
//                                   const EdgeInsets.only(top: 20, right: 10),
//                               child: Text(
//                                 '${data.pricePrduct} ฿',
//                                 style: GoogleFonts.notoSansThai(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.w600,
//                                   color: Color(0xFF4E6C50),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(
//                   width: 220,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Consumer(builder: (context, watch, _) {
//                         final productRepository = ref.watch(productProvider);
//                         final productId = data.productId;
//                         return FutureBuilder(
//                           future: productRepository
//                               .getProductCountFromDatabase(productId),
//                           builder: (context, AsyncSnapshot<int> snapshot) {
//                             if (snapshot.connectionState ==
//                                 ConnectionState.waiting) {
//                               return CircularProgressIndicator();
//                             } else {
//                               if (snapshot.hasData) {
//                                 final maxProductCount = snapshot.data!;
//                                 final countProducts = CountProducts(
//                                   employeeId: 0, // ระบุค่าตามที่ต้องการ
//                                   productId: productId,
//                                   countDate: DateTime(
//                                       2023, 8, 31), // ระบุค่าตามที่ต้องการ
//                                   countSell: 0, // ระบุค่าตามที่ต้องการ
//                                   expire: 0, // ระบุค่าตามที่ต้องการ
//                                   remaining: maxProductCount.toString(),
//                                 );
//                                 return ButtonAddSaler(
//                                   maxProductCount: maxProductCount,
//                                   productId: productId,
//                                   countProducts: countProducts,
//                                 );
//                               } else {
//                                 return Text("No data");
//                               }
//                             }
//                           },
//                         );
//                       }),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
