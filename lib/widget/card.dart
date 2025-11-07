import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'dart:async';
import '../model/products.dart';
import '../repository/stock_reprository.dart';

class CustomCardWidget extends ConsumerStatefulWidget {
  final ProductResponse data;
  final int index;
  final int employeeId;

  const CustomCardWidget(
      {required this.data, required this.index, required this.employeeId});

  @override
  ConsumerState<CustomCardWidget> createState() => _CustomCardWidgetState();
}

class _CustomCardWidgetState extends ConsumerState<CustomCardWidget> {
  static const double textSize18 = 18.0;
  static const double textSize15 = 15.0;
  static const double textSize10 = 15.0;
  TextEditingController _expireController = TextEditingController();
  Timer? _timer;
  bool _checked = false;
  // Cached stock data for this card to avoid repeated DB calls
  Map<String, dynamic>? _stockData;
  bool _stockLoading = true;
  // (removed unused _stockError field)
  bool _updating = false;

  @override
  void initState() {
    super.initState();
    _loadStock();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(minutes: 1), (timer) {
      _checkExpirationTime();
    });
  }

  Future<void> _checkExpirationTime() async {
    if (_checked) {
      _timer?.cancel();
      return;
    }
    // Use cached stock data if available. If not yet loaded, skip.
    final stockData = _stockData;
    if (stockData == null) return;
    try {
      final expirationTime = stockData['ExpirationTime'] ?? '';
      final importDate = stockData['ImportDate'] ?? '';
      final currentTime = DateTime.now();
      if (expirationTime.isNotEmpty && importDate.isNotEmpty) {
        final expirationDateTime = _parseTime(expirationTime);
        final importDateTime = DateTime.parse(importDate);

        print('Current Time: $currentTime');
        print('Expiration Time: $expirationDateTime');
        print('Import Date: $importDateTime');

        if ((currentTime.isAfter(expirationDateTime) ||
                currentTime.isAtSameMomentAs(expirationDateTime)) &&
            (currentTime.year == importDateTime.year &&
                currentTime.month == importDateTime.month &&
                currentTime.day == importDateTime.day)) {
          final count = stockData['Count'] ?? 0;
          print('Count: $count');

          if (mounted) {
            setState(() {
              _expireController.text = count.toString();
            });
          }
        } else {
          if (mounted) {
            setState(() {
              _expireController.text = '0';
            });
          }
        }

        // Set _checked to true and cancel the timer after the first check
        _checked = true;
        _timer?.cancel();
      }
    } catch (e) {
      print('Error checking expiration time: $e');
    }
  }

  DateTime _parseTime(String timeString) {
    final now = DateTime.now();
    final parts = timeString.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    return DateTime(now.year, now.month, now.day, hour, minute);
  }

  Future<Map<String, dynamic>?> _fetchProductStock() async {
    // Return cached data if present
    if (_stockData != null) return _stockData;

    try {
      final stockResponse = await StockCountRepository.getProductStock(
          widget.data.productId.toInt());
      print('Stock Response: $stockResponse');
      // cache
      _stockData = stockResponse;
      _stockLoading = false;
      return stockResponse;
    } catch (e) {
      print('Error fetching product stock: $e');
      _stockLoading = false;
      return null;
    }
  }

  Future<void> _loadStock() async {
    // Load stock once and cache it
    try {
      final data = await StockCountRepository.getProductStock(
          widget.data.productId.toInt());
      if (!mounted) return;
      // determine default expired value to prefill expire text field
      int expireDefault = 0;
      try {
        if (data != null) {
          // prefer explicit 'expire' field if provided
          final expireField = data['expire'];
          if (expireField != null) {
            expireDefault = _tryParseInt(expireField);
          } else {
            // fallback: if ExpirationTime and ImportDate indicate expiration today,
            // use Count as the expired amount
            final expTime = (data['ExpirationTime'] ?? '').toString();
            final importDate = (data['ImportDate'] ?? '').toString();
            if (expTime.isNotEmpty && importDate.isNotEmpty) {
              try {
                final expDt = _parseTime(expTime);
                final impDt = DateTime.parse(importDate);
                final now = DateTime.now();
                if ((now.isAfter(expDt) || now.isAtSameMomentAs(expDt)) &&
                    now.year == impDt.year &&
                    now.month == impDt.month &&
                    now.day == impDt.day) {
                  expireDefault = _tryParseInt(data['Count'] ?? 0);
                }
              } catch (e) {
                // ignore parse errors and keep expireDefault == 0
                print('Error parsing expiration/import dates: $e');
              }
            }
          }
        }
      } catch (e) {
        print('Error determining default expire value: $e');
      }

      setState(() {
        _stockData = data;
        _stockLoading = false;
        // only set controller if user hasn't typed anything yet
        if ((_expireController.text).trim().isEmpty && expireDefault > 0) {
          _expireController.text = expireDefault.toString();
        }
      });
    } catch (e) {
      print('Error loading stock for product ${widget.data.productId}: $e');
      if (!mounted) return;
      setState(() {
        _stockLoading = false;
      });
    }
  }

  void _updateStock() async {
    if (_updating) return;
    setState(() {
      _updating = true;
    });

    try {
      final stockData = _stockData ?? await _fetchProductStock();
      if (stockData == null) throw Exception('No stock data');

      final countSell = stockData['Count_sell'] ?? 0;
      final import = stockData['Count'] ?? 0;
      final totalAmount = stockData['Total_Amount'] ?? 0;
      final remaining = stockData['remaining'] ?? 0;

      final countSellInt = _tryParseInt(countSell);
      final importInt = _tryParseInt(import);
      final totalAmountInt = _tryParseInt(totalAmount);
      final remainingInt = _tryParseInt(remaining);

      final expire = _tryParseInt(_expireController.text);

      final remain = remainingInt + importInt - totalAmountInt - expire;

      await StockCountRepository.updateOrInsertStockCount(
        widget.data.productId.toInt(),
        widget.employeeId,
        countSellInt,
        expire,
        remain,
        countDate: DateTime.now().toIso8601String(),
      );

      // Refresh cached stock
      final refreshed = await StockCountRepository.getProductStock(
          widget.data.productId.toInt());
      if (mounted) {
        setState(() {
          _stockData = refreshed;
        });
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('บันทึกเรียบร้อย')));
      }
    } catch (e) {
      print('Error updating stock: $e');
      if (mounted)
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('เกิดข้อผิดพลาด: $e')));
    } finally {
      if (mounted) setState(() => _updating = false);
    }
  }

  int _tryParseInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _expireController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Build UI using cached stock data to avoid extra FutureBuilders
    final productName = widget.data.nameProduct;
    final import = _stockData?['Count'] ?? 0;
    final expire = _stockData?['expire'] ?? 0;
    final remaining = _stockData?['remaining'] ?? 0;
    final totalAmount = _stockData?['Total_Amount'] ?? 0;

    final importInt = _tryParseInt(import);
    final expireInt = _tryParseInt(expire);
    final remainingInt = _tryParseInt(remaining);
    final totalAmountInt = _tryParseInt(totalAmount);

    final total = remainingInt + importInt - totalAmountInt - expireInt;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        elevation: 3,
        color: Colors.white,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10, top: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${widget.index + 1}. $productName',
                      style: GoogleFonts.notoSansThai(
                        fontSize: textSize18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF362706),
                      ),
                    ),
                  ),
                  // small loader indicator if data still loading
                  if (_stockLoading)
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                ],
              ),
            ),
            Divider(
              color: Color(0x9247724A),
              thickness: 2,
              endIndent: 1,
            ),
            SizedBox(
              height: 80,
              child: Stack(
                children: [
                  Container(
                    height: 60,
                    color: Color(0xFFDBE7C6),
                    child: Padding(
                      padding:
                          const EdgeInsets.only(left: 10, right: 10, top: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(children: [
                            Text('ยกมา',
                                style: GoogleFonts.notoSansThai(
                                    fontSize: textSize18,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF203722)))
                          ]),
                          Column(children: [
                            Text('เข้า',
                                style: GoogleFonts.notoSansThai(
                                    fontSize: textSize18,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF203722)))
                          ]),
                          Column(children: [
                            Text('ขาย',
                                style: GoogleFonts.notoSansThai(
                                    fontSize: textSize18,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF203722)))
                          ]),
                          Column(children: [
                            Text('เสีย',
                                style: GoogleFonts.notoSansThai(
                                    fontSize: textSize18,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF203722)))
                          ]),
                          Column(children: [
                            Text('เหลือ',
                                style: GoogleFonts.notoSansThai(
                                    fontSize: textSize18,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF203722)))
                          ]),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildColumnValue(remainingInt),
                  _buildColumnValue(importInt),
                  _buildColumnValue(totalAmountInt),
                  _buildEditableExpireValue(),
                  _buildColumnValue(total)
                ],
              ),
            ),
            Divider(
              color: Color(0x9247724A),
              thickness: 2,
              endIndent: 1,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10, left: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text(
                              'เช็คสต็อกแล้ว กดบันทึก >>',
                              style: GoogleFonts.notoSansThai(
                                fontSize: textSize10,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF362706),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            ElevatedButton(
                              style: ButtonStyle(
                                backgroundColor:
                                    MaterialStateProperty.all<Color>(
                                        Color(0xFFFFD0D0)),
                              ),
                              onPressed: _updateStock,
                              child: Text(
                                'บันทึก',
                                style: GoogleFonts.notoSansThai(
                                  fontSize: textSize10,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF362706),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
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

  _buildEditableExpireValue() {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: 60,
              child: Center(
                child: TextField(
                  controller: _expireController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(
                        3), // กำหนดให้ใส่ได้ไม่เกิน 3 หลัก
                  ],
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  ),
                  style: GoogleFonts.notoSansThai(
                    fontSize: textSize15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF203722),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
