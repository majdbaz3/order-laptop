import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/cart_controller.dart';

class PriceDetailsWidget extends StatelessWidget {
  const PriceDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {

    final CartController cart = Get.find();

    return Obx(() => Container(


      child: Column(
        children: [
          Text("Total: ${cart.totalPrice.value}\$"),

        ],
      ),
    ));
  }
}