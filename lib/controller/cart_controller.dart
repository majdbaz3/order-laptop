import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../api_service.dart';

class CartController extends GetxController {
  final ApiService _apiService = ApiService();

  // نستخدم RxList لجعل القائمة قابلة للتحديث تلقائياً
  var cartItems = [].obs;
  var totalPrice = 0.0.obs;
  var isLoading = false.obs;

  void addToCart(Map<String, dynamic> productData, int quantity) {
    // منطق الإضافة الخاص بك
    cartItems.add({...productData, 'quantity': quantity});
    update();
  }

  void removeItem(dynamic itemId) {
    cartItems.removeWhere((item) => item['id'] == itemId);
  }
}