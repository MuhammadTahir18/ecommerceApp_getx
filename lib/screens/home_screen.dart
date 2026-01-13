import 'package:ecommerce_app/rest_apis/model/Product.dart';
import 'package:ecommerce_app/services/get_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final productController=Get.put(ProductController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Products",style: TextStyle(color: Colors.black),),
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: Icon(Icons.menu),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.shopping_cart)),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (productController.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else {
                return GridView.builder(
                  itemCount: productController.productItems.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.5,
                  ),
                  itemBuilder: (context, index) {
                    return ProductItemsDisplay(
                      product: productController.productItems[index],
                    );
                  },
                );
              }
            }),
          ),

        ],
      ),
    );
  }
}
class ProductItemsDisplay extends StatelessWidget {
  final Product product;
  const ProductItemsDisplay({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return  Material(
      borderRadius: BorderRadius.circular(10.0),
      elevation: 3,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 160.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.0),
                image: DecorationImage(image: NetworkImage(product.image))
              ),
            ),
            SizedBox(height: 10.0,),
            Text(
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              product.title, style: TextStyle(
              fontWeight: FontWeight.bold,
            ),),
            SizedBox(height: 10.0,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                     color: Colors.green
                  ),
                  child: Row(
                    children: [
                      Text(product.rating.rate.toString(), style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.0,
                        color: Colors.white
                      ),),
                    SizedBox(width: 5.0,),
                      Icon(Icons.star, color: Colors.white,size: 18,)
                    ],
                  ),
                ),
                Text(product.category.name.toLowerCase(),style: TextStyle(
                  fontWeight: FontWeight.bold,fontSize: 12,

                ),)
              ],
            ),
            SizedBox(height: 10.0,),
            Text("\$${product.price}", style: TextStyle(
              fontSize: 20.0,
            ),)
          ],
        ),
      ),
    );
  }
}
