// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'view/login_screen.dart';
import 'view/welcome_screen.dart';
import 'repository/stock_reprository.dart';

void main() async {
  // เรียกใช้งานฟังก์ชันเพื่อบันทึกข้อมูลเมื่อพนักงานล็อกอิน
  // await LoginRepository.logLogin('employee123', 'login');
  WidgetsFlutterBinding.ensureInitialized(); //เตรียมuiก่อนต่อdb
  await StockCountRepository.openConnection();
  runApp(ProviderScope(
    // overrides: [
    //   // สร้าง Provider ของ ProductRepository และ ScannedProducts
    //   productProvider
    //       .overrideWithProvider(Provider((ref) => ProductRepository())),
    //   scannedProductsProvider.overrideWithProvider(
    //       Provider((ref) => ScannedProducts())
    //           as ChangeNotifierProvider<ScannedProducts>),
    // ],
    child: MyApp(),
  ));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context, ref) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: ref.watch(routerProvider),
    );
  }
}

final routerProvider = Provider<GoRouter>((ref) => GoRouter(
      routes: [
        GoRoute(
            path: '/',
            pageBuilder: (context, state) {
              return NoTransitionPage(child: WelcomeScreen());
            }),
        GoRoute(
            path: '/log',
            pageBuilder: (context, state) {
              return NoTransitionPage(child: LoginScreen());
            }),
        // GoRoute(
        //     path: '/MainPage',
        //     pageBuilder: (context, state) {
        //       return NoTransitionPage(child: MainScreen());
        //     }),
        // GoRoute(
        //     path: '/Sale',
        //     pageBuilder: (context, state) {
        //       return NoTransitionPage(child: SalerScreen());
        //     }),
        // GoRoute(
        //     path: '/finish',
        //     pageBuilder: (context, state) {
        //       return NoTransitionPage(child: FinishScreen());
        //     }),
        // GoRoute(
        //     path: '/Imported',
        //     pageBuilder: (context, state) {
        //       return NoTransitionPage(
        //           child: ImportedScreen(
        //               employeeId: ,
        //               ));
        //     }),
        // GoRoute(
        //     path: '/Imported',
        //     pageBuilder: (context, state) {
        //       return NoTransitionPage(child: CheckStockedScreen());
        //     }),
      ],
    ));
