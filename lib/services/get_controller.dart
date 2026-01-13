import 'dart:math';

import 'package:ecommerce_app/rest_apis/model/Product.dart';
import 'package:ecommerce_app/services/services.dart';
import 'package:get/get.dart';

class ProductController extends GetxController{
  var productItems=<Product>[].obs;
   var  isLoading=true.obs;
  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }
  void fetchProducts() async{
    isLoading(true);
    try{
     var products= await RemoteService().fetchProducts();
     if(products!=null) {
       productItems.assignAll(products);

     }
    }finally{
      isLoading(false);
    }

  }
}