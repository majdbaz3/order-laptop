import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();
  

  final String baseUrl = "http://10.0.2.2:3000/api"; 

  ApiService() {
    _dio.options.baseUrl = baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);
  }


  Map<String, String> _getHeaders(String token) {
    return {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
  }


  Future<Response> getUserCart(String token) async {
    return await _dio.get(
      '/cart/userCart',
      options: Options(headers: _getHeaders(token)),
    );
  }


  Future<Response> createOrder(String token, String addressId, String notes) async {
    return await _dio.post(
      '/order/createOrder',
      data: {
        "shippingAddressId": addressId,
        "notes": notes,
      },
      options: Options(headers: _getHeaders(token)),
    );
  }
}