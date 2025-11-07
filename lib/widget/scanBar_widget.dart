import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:qrscan/qrscan.dart' as scanner;

import '../repository/barcode_repo.dart';
import '../repository/products_repository.dart';
import '../view/pay.dart';
import '../view/payment_screen.dart';

// class ScanBarcodeWidget {
class ScanBarcodeWidget extends ConsumerStatefulWidget {
  final int employeeId; // เพิ่มตัวแปร employeeId
  // final int productId;

  const ScanBarcodeWidget({
    Key? key,
    required this.employeeId,
    // required this.productId
  }) : super(key: key);

  @override
  ConsumerState<ScanBarcodeWidget> createState() => _ScanBarcodeWidgetState();
}

class _ScanBarcodeWidgetState extends ConsumerState<ScanBarcodeWidget> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    scanBarcode();
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: Color(0xFF4E6C50),
              ),
            ),
          )
        : SizedBox.shrink();
  }

  void scanBarcode() async {
    String? cameraScanResult = await scanner.scan();
    if (cameraScanResult != null) {
      navigateToScanResult(context, cameraScanResult);
    }
  }

  void navigateToScanResult(BuildContext context, String scanResult) async {
    final productRepository = ref.read(productProvider);
    await ProductRepository.openConnection();
    final productData =
        await productRepository.getProductNameFromBarcode(scanResult);

    if (productData != null) {
      ref
          .read(scannedProductsProvider)
          .addProduct(productData); // เพิ่มข้อมูลสินค้าลงใน Provider
    }

    // ignore: use_build_context_synchronously
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentScreen(
          scannedProducts: ref.read(scannedProductsProvider).products,
          employeeId: widget.employeeId,
          // productId: widget.productId,
          // ใช้ข้อมูลจาก Provider มาเป็น scannedProducts
        ),
      ),
    );
  }
}
