
import 'package:e_commerce_flutter/controllers/product_controller.dart';
import 'package:e_commerce_flutter/models/product_model.dart';
import 'package:e_commerce_flutter/screens/Cart/cart_screen.dart';
import 'package:e_commerce_flutter/screens/products/product_details_page.dart';
import 'package:e_commerce_flutter/screens/setting/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class ProductScreen extends StatelessWidget {
  ProductScreen({super.key});
  ProductController productController=Get.put (ProductController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product'),
        actions: [

          InkWell(
              onTap: (){
                Get.to(CartScreen());
              },
              child: Icon(Icons.shopping_cart,)),
          SizedBox(width: 15.0),
          InkWell(
              onTap: (){
                Get.to(SettingScreen());
              },
              child: Icon(Icons.settings,)),
          SizedBox(width: 15,),
        ],

      ),

      /* body: Center(
        child: ElevatedButton(onPressed: (){
          productController.getProduct();
        }, child: Text('Get products',style: TextStyle(fontSize: 50.0,),)),
      ),*/
      body: GetBuilder<ProductController>(

          builder: (_) {
            return productController.isLoading? Center(child:
            /* CircularProgressIndicator(),*/
            Text('products loading...')
            ):Padding(
              padding: const EdgeInsets.only(left: 12.0,right: 12.0),
              child: GridView.builder(
                  itemCount: productController.products.length,
                  gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10.0,
                      mainAxisSpacing: 10.0,
                      childAspectRatio: 1),
                  itemBuilder: (context,index){
                    ProductModel product=productController.products[index];
                    return InkWell(
                      onTap: (){
                        Get.to(ProductDetailsPage(),
                            arguments: {
                              'products':product
                            });
                      },
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            children: [
                              Image.network(product.image!,height: 100,width: 100,fit: BoxFit.contain,),
                              SizedBox(height: 10.0),
                              Text(product.title!,overflow: TextOverflow.ellipsis,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text('\$'),
                                        Text(product.price.toString(),),]),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.star,color: Colors.orange,),
                                      Text(product.rating!.rate.toString()),
                                    ],
                                  )],
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
            );
          }
      ),
    );
  }
}
