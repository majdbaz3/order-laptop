import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'screens/Laptop_screen.dart';
import 'controller/product_controller.dart';
import 'controller/cart_controller.dart';

void main() {

  Get.put(ProductController());
  Get.put(CartController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return GetMaterialApp(
      title: 'Laptop Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
      home: LaptopScreen(),
    );
  }
}