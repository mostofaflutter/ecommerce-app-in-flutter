
import 'package:e_commerce_flutter/controllers/product_controller.dart';
import 'package:e_commerce_flutter/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  ProductController productController=Get.put(ProductController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Cart'),),
        body: ListView.builder(
          itemCount: productController.carts.length,
          itemBuilder:(context, index){
            return cartProductView(productController.carts[index]);
          },

        ));

  }
  Widget cartProductView(ProductModel product){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 4.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.0),
        child: Card(
          child: ListTile(
            leading:Image.network(product.image!),
            title: Text(product.title!,
              maxLines: 1,overflow: TextOverflow.ellipsis, ),
            subtitle: Text(
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                product.description!),
          ),
        ),
      ),
    );
  }
}
