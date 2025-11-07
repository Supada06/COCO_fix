import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../model/checked_model.dart';
import '../model/products.dart';
import '../model/stock_model.dart';
import '../repository/stock_reprository.dart';

class ImportCardWidget extends ConsumerStatefulWidget {
  final ProductResponse data;
  final int index;
  final int employeeId;

  const ImportCardWidget(
      {required this.data, required this.index, required this.employeeId});

  @override
  ConsumerState<ImportCardWidget> createState() => _ImportCardWidgetState();
}

class _ImportCardWidgetState extends ConsumerState<ImportCardWidget> {
  static const double textSize18 = 18.0;
  static const double textSize15 = 15.0;
  static const double textSize10 = 15.0;

  Future<Map<String, dynamic>?> _fetchProductStock() async {
    final stockResponse = await StockCountRepository.getProductStock(
        widget.data.productId.toInt());
    return stockResponse;
  }

  void _updateStock(int newCount) async {
    // Update stock in the database with the new count directly
    await StockCountRepository.updateImport(
      widget.data.productId.toInt(),
      widget.employeeId,
      newCount,
      ImportDate: DateTime.now().toIso8601String(),
    );

    // Reload the product stock after updating
    setState(() {});
  }

  Future<void> _showEditDialog(int currentCount) async {
    TextEditingController _controller =
        TextEditingController(text: currentCount.toString());

    return showDialog<void>(
      context: context,
      barrierDismissible: false, // User must tap button to dismiss the dialog
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'แก้ไขจำนวนสินค้านำเข้า',
            style: GoogleFonts.notoSansThai(
                color: const Color(0xFF4E6C50), fontSize: 20),
          ),
          content: TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            maxLength: 3,
            decoration: InputDecoration(
              hintText: 'กรอกจำนวน (สามหลัก)',
              labelStyle: GoogleFonts.notoSansThai(
                color: const Color(0xFF4E6C50),
              ),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(
                'ยกเลิก',
                style: GoogleFonts.notoSansThai(
                  color: const Color(0xFF4E6C50),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text(
                'ตกลง',
                style: GoogleFonts.notoSansThai(
                  color: const Color(0xFF4E6C50),
                ),
              ),
              onPressed: () {
                final int? newCount = int.tryParse(_controller.text);
                if (newCount != null && newCount >= 0 && newCount < 1000) {
                  Navigator.of(context).pop();
                  _updateStock(newCount);
                } else {
                  // Show error message if the input is invalid
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('กรุณากรอกตัวเลขสามหลักที่ถูกต้อง'),
                    ),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        elevation: 3,
        color: Colors.white,
        child: Column(
          children: [
            FutureBuilder<Map<String, dynamic>?>(
              future: _fetchProductStock(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                      child: CircularProgressIndicator(
                    color: Color(0xFF4E6C50),
                  ));
                }
                if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                }
                final productName =
                    snapshot.data?['NameProduct'] ?? 'Name Not Available';
                // final countSell = snapshot.data?['Count_sell'] ?? 0;
                final importCount = snapshot.data?['Count'] ?? 0;

                return Column(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 20, right: 20, top: 25),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${widget.index + 1}. $productName',
                            style: GoogleFonts.notoSansThai(
                              fontSize: textSize18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF362706),
                            ),
                          ),
                          _buildColumnValue(importCount),
                        ],
                      ),
                    ),
                    Divider(
                      color: Color(0x9247724A),
                      thickness: 2,
                      endIndent: 1,
                    ),
                    Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              right: 10, left: 15, top: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  Text('แก้ไขจำนวนให้ถูกต้อง >>',
                                      style: GoogleFonts.notoSansThai(
                                        fontSize: textSize10,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF362706),
                                      )),
                                ],
                              ),
                              Column(
                                children: [
                                  ElevatedButton(
                                    style: ButtonStyle(
                                        backgroundColor:
                                            MaterialStateProperty.all<Color>(
                                      Color(0xFFFFD0D0),
                                    )),
                                    onPressed: () =>
                                        _showEditDialog(importCount),
                                    child: Text('แก้ไข',
                                        style: GoogleFonts.notoSansThai(
                                          fontSize: textSize10,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF362706),
                                        )),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  _buildColumnValue(
    int value,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(
            left: 15,
            right: 15,
          ),
          child: Row(
            children: [
              Text(
                '$value',
                style: GoogleFonts.notoSansThai(
                  fontSize: textSize15,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF203722),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
