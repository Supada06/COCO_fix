import 'package:flutter_riverpod/flutter_riverpod.dart';

// สร้าง provider สำหรับเก็บค่าตัวแปร countSell
final countSellProvider = StateProvider<int>((ref) => 0);

// สร้าง provider สำหรับเก็บค่าตัวแปร import
final importProvider = StateProvider<int>((ref) => 0);

// สร้าง provider สำหรับเก็บค่าตัวแปร totalAmount
final totalAmountProvider = StateProvider<int>((ref) => 0);

// สร้าง provider สำหรับเก็บค่าตัวแปร expire
final expireProvider = StateProvider<int>((ref) => 0);

// สร้าง provider สำหรับเก็บค่าตัวแปร total
final totalProvider = StateProvider<int>((ref) => 0);
