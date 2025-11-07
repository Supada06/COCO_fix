import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import '../repository/products_repository.dart';
import '../repository/sale_repository.dart';
import '../view/main_screen.dart';
import '../widget/scanBar_widget.dart';

class PaymentScreen extends ConsumerStatefulWidget {
  final List<Map<String, dynamic>> scannedProducts;
  // final int productId;
  final int employeeId; // เพิ่มตัวแปร employeeId

  const PaymentScreen(
      {required this.scannedProducts,
      required this.employeeId,
      // required this.productId,
      Key? key})
      : super(key: key);

  @override
  ConsumerState<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  late Map<String, int> productCounts =
      {}; // เพิ่มตัวแปรเก็บจำนวนสินค้าแต่ละรายการ
  int? selectedPaymentMethod; // 1 for cash, 2 for transfer

  void onPressedClearButton(BuildContext context) {
    final scannedProducts = ref.read(scannedProductsProvider);
    scannedProducts.clearProducts();
  }

  void calculateProductCounts() {
    productCounts.clear();
    for (final product in widget.scannedProducts) {
      final barcode = product['Barcode'] as String;
      productCounts[barcode] = (productCounts[barcode] ?? 0) + 1;
    }
  }

  double getTotalPrice() {
    double totalPrice = 0.0;

    for (final product in widget.scannedProducts) {
      final price = product['PricePrduct'];
      final count = productCounts[product['Barcode']] ?? 1;

      if (price != null) {
        totalPrice += price.toDouble();
      }
    }

    return totalPrice;
  }

  void _saveSale() async {
    if (selectedPaymentMethod == null) {
      _showPaymentMethodAlert();
      return;
    }

    final paymentMethod = selectedPaymentMethod == 1 ? 'Cash' : 'Transfer';

    try {
      await ref.read(saveSaleProvider).saveSale(
            scannedProducts: widget.scannedProducts,
            employeeId: widget.employeeId,
            paymentMethod: paymentMethod,
          );
      onPressedClearButton(context);
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return MainScreen(
          employeeId: widget.employeeId,
          // productId: widget.productId,
        );
      }));
    } catch (e) {
      print('Error saving sale: $e');
    }
  }

  void _showPaymentMethodAlert() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'เลือกวิธีชำระเงิน',
          style: GoogleFonts.notoSansThai(
            color: const Color(0xFF4E6C50),
          ),
        ),
        content: Text(
          'กรุณาเลือกวิธีชำระเงินก่อนดำเนินการต่อ',
          style: GoogleFonts.notoSansThai(
            color: const Color(0xFF4E6C50),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text(
              'ตกลง',
              style: GoogleFonts.notoSansThai(
                color: const Color(0xFF4E6C50),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    calculateProductCounts();
    double totalPrice = getTotalPrice();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 80,
        title: Text(
          'ชำระเงิน',
          style: GoogleFonts.notoSansThai(
            color: Color.fromARGB(255, 32, 32, 32),
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Padding(
            padding: EdgeInsets.only(left: 10),
            child: Icon(Icons.arrow_back_ios_rounded, size: 30),
          ),
          tooltip: 'Back to StartPage',
          color: Color.fromARGB(255, 17, 1, 1),
          onPressed: () {
            onPressedClearButton(context);
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return MainScreen(
                employeeId: widget.employeeId,
                // productId: widget.productId,
              );
            }));
          },
        ),
        systemOverlayStyle: SystemUiOverlayStyle.light,
        elevation: 1.0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Container(
                        width: 350,
                        height: 45,
                        decoration: ShapeDecoration(
                          color: Color(0xFFD1DEB6),
                          shape: ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          'รายการสินค้า',
                          style: GoogleFonts.notoSansThai(fontSize: 22),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: widget.scannedProducts.length,
                itemBuilder: (context, index) {
                  final product = widget.scannedProducts[index];
                  final barcode = product['Barcode'];
                  final count = productCounts[barcode] ?? 1;

                  final isFirstOccurrence = widget.scannedProducts
                          .indexWhere((p) => p['Barcode'] == barcode) ==
                      index;

                  if (isFirstOccurrence) {
                    return Card(
                      color: Colors.white,
                      margin: EdgeInsets.symmetric(vertical: 3, horizontal: 10),
                      child: ListTile(
                        title: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 25),
                              child: product['ImageProduct'] != null
                                  ? Image.memory(
                                      Base64Decoder()
                                          .convert(product['ImageProduct']),
                                      width: 70,
                                    )
                                  : SizedBox(
                                      width: 70,
                                      child: Center(
                                        child: Text('No Image'),
                                      ),
                                    ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: SizedBox(
                                width: 130,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${product['NameProduct'] ?? 'No Product'}',
                                      style: GoogleFonts.notoSansThai(
                                          fontSize: 18),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: Text(
                                      '฿${product['PricePrduct'] ?? 'No Product'}',
                                      style: GoogleFonts.notoSansThai(
                                          fontSize: 18),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                  Text(
                                    'x $count',
                                    style:
                                        GoogleFonts.notoSansThai(fontSize: 18),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                },
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: SizedBox(
                    width: 280,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        backgroundColor: Color(0xFF909290),
                      ),
                      onPressed: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return ScanBarcodeWidget(
                            employeeId: widget.employeeId,
                            // productId: widget.productId,
                          );
                        }));
                      },
                      child: Text(
                        'เพิ่มสินค้า',
                        style: GoogleFonts.notoSansThai(
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const Divider(indent: 20, thickness: 1, endIndent: 5),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Container(
                        width: 350,
                        height: 45,
                        decoration: ShapeDecoration(
                          color: Color(0xFFD1DEB6),
                          shape: ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          'วิธีชำระเงิน',
                          style: GoogleFonts.notoSansThai(fontSize: 22),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              StatefulBuilder(
                builder: (BuildContext context, StateSetter setState) {
                  return Column(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(left: 20, right: 20, top: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Wrap(
                              children: [
                                Icon(Icons.monetization_on_rounded, size: 30),
                                Padding(
                                  padding: EdgeInsets.only(left: 20),
                                  child: Text(
                                    'เงินสด',
                                    style: GoogleFonts.notoSansThai(
                                      fontSize: 20,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Radio(
                              value: 1,
                              groupValue: selectedPaymentMethod,
                              activeColor: const Color(0xFF4E6C50),
                              onChanged: (value) {
                                setState(() {
                                  selectedPaymentMethod = value as int;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(left: 20, right: 20, top: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Wrap(
                              children: [
                                Icon(Icons.account_balance_rounded, size: 30),
                                Padding(
                                  padding: EdgeInsets.only(left: 20),
                                  child: Text(
                                    'โอนจ่าย',
                                    style: GoogleFonts.notoSansThai(
                                      fontSize: 20,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Radio(
                              value: 2,
                              groupValue: selectedPaymentMethod,
                              activeColor: const Color(0xFF4E6C50),
                              onChanged: (value) {
                                setState(() {
                                  selectedPaymentMethod = value as int;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              const Divider(indent: 20, thickness: 1, endIndent: 5),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Container(
                        width: 350,
                        height: 45,
                        decoration: ShapeDecoration(
                          color: Color(0xFFD1DEB6),
                          shape: ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          'ยอดที่ต้องชำระ',
                          style: GoogleFonts.notoSansThai(fontSize: 22),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: Text(
                        'ยอดรวมทั้งหมด',
                        style: GoogleFonts.notoSansThai(fontSize: 20),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(right: 20),
                      child: Text(
                        '฿${totalPrice.toStringAsFixed(2)}',
                        style: GoogleFonts.notoSansThai(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Color.fromARGB(255, 62, 91, 64),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(indent: 20, thickness: 1, endIndent: 5),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        height: 180,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10, left: 5),
                    child: Text(
                      'ยอดที่ต้องชำระ',
                      style: GoogleFonts.notoSansThai(
                        fontSize: 23,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10, right: 5),
                    child: Text(
                      '฿${totalPrice.toStringAsFixed(2)}',
                      style: GoogleFonts.notoSansThai(
                        fontSize: 25,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: SizedBox(
                    width: 280,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        backgroundColor: Color(0xFF4E6C50),
                      ),
                      onPressed: () async {
                        _saveSale();
                      },
                      child: Text(
                        'ดำเนินการต่อ',
                        style: GoogleFonts.notoSansThai(
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
