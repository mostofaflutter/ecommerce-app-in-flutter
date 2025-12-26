import 'package:e_commerce_flutter/const/all_colors.dart';
import 'package:e_commerce_flutter/controllers/product_controller.dart';
import 'package:e_commerce_flutter/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class ProductDetailsPage extends StatelessWidget {
  ProductDetailsPage({super.key});
  ProductController productController=Get.put(ProductController());
  @override
  Widget build(BuildContext context) {
    ProductModel product=Get.arguments['products'];
    print(product);
    return Scaffold(
      appBar: AppBar(
        title: Text('products details'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: Image.network(product.image!,height: 150.0,
                      width: Get.width,fit: BoxFit.contain,),
                  ),
                  SizedBox(height: 12.0,),
                  Text(product.title!,style: TextStyle(fontSize: 18.0)),
                  SizedBox(height: 8.0,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text('\$', style: TextStyle(fontSize: 18.0,
                                fontWeight: FontWeight.bold),),
                            Text(product.price.toString(),
                              style: TextStyle(fontSize: 16.0,fontWeight: FontWeight.bold),
                            ),]),

                      Container(
                        decoration: BoxDecoration(
                            color: AllColors.primaryColors,
                            borderRadius: BorderRadius.circular(50.0)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(product.category!,
                            style: TextStyle(color: AllColors.whiteColors),),
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(Icons.star,color: Colors.orange,),
                          Text(product.rating!.rate.toString(),
                            style: TextStyle(fontSize: 16.0,fontWeight: FontWeight.bold),
                          ),
                        ],
                      )],
                  ),
                  SizedBox(height: 10.0,),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(product.description!,
                      style: TextStyle(color:AllColors.blackColors,fontSize: 16,
                          fontWeight:FontWeight.w500  ),),
                  )

                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 12.0,
                right: 12.0,top: 5.0,bottom: 25.0),
            child: InkWell(
              onTap: (){
                productController.addToCart(product);
                Get.back();
              },
              child: Container(
                height: 70.0,
                width: Get.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50.0),
                  color: AllColors.primaryColors,
                ),
                child: Center(
                  child: Text('add to Cart',
                    style: TextStyle(fontSize:22,
                        fontWeight: FontWeight.bold,
                        color: AllColors.whiteColors),

                  ),
                ),

              ),
            ),
          )
        ],
      ),
    );
  }
}
