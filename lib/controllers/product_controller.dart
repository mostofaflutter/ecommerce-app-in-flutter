
import 'dart:convert';

import 'package:e_commerce_flutter/models/product_model.dart';
import 'package:e_commerce_flutter/services/product_services.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ProductController extends GetxController {
  ProductServices productServices = ProductServices();
  List<ProductModel> products=[];
  List <ProductModel> carts=[];
  bool isLoading=false;
  @override
  void onInit() {
    getProduct();
    // TODO: implement onInit
    super.onInit();
  }
  getProduct() async {
    isLoading=true;
    update();
    try {
      http.Response response = await productServices.getProducts();
      print('code: ${response.statusCode}');

      if (response.statusCode == 200) {
        var result= jsonDecode(response.body);
        for (int i=0;i<result.length;i++){
          products.add(ProductModel.fromJson(result[i]));
        }
        // print(products.length);
        isLoading=false;
        update();
      } else {
        print("something went wrong ${response.statusCode}");
      }
    } catch (e) {
      print(e.toString());
    }
  }

  addToCart(ProductModel product){
    carts.add(product);
    update();
    print(carts);
  }
}
