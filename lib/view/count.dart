// import 'package:flutter/material.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:coco_store_mobile/repository/products_repository.dart';
// final lastCountProductProvider = FutureProvider.autoDispose((ref) async {
//   final productId = ref.watch(productIdProvider); // อ่านค่า productId จาก Provider ที่มีอยู่
//   final countProduct = await ref.container
//       .read(productProvider)
//       .getProductCountFromLastCountDate(productId);
//   return countProduct;
// });


// class CheckStockedScreen extends ConsumerWidget {
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final countProductAsyncValue = ref.watch(lastCountProductProvider);
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Check Stocked Screen'),
//       ),
//       body: countProductAsyncValue.when(
//         loading: () => CircularProgressIndicator(),
//         error: (error, stackTrace) => Text('Error: $error'),
//         data: (countProduct) {
//           // ใช้ countProduct เพื่อแสดงข้อมูลสินค้าใน UI
//           return ListView.builder(
//             itemCount: countProduct.length,
//             itemBuilder: (context, index) {
//               // แสดงข้อมูลสินค้าแต่ละรายการ
//               return ListTile(
//                 title: Text(countProduct[index].name),
//                 subtitle: Text('Remaining: ${countProduct[index].remaining}'),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
