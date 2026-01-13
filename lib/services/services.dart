import 'package:http/http.dart'as http;

import '../rest_apis/model/Product.dart';
class RemoteService{
   static var client=http.Client();
   Future<List<Product>?> fetchProducts()async{
     var response=await client.get(Uri.parse("https://fakestoreapi.com/products"));
      if(response.statusCode==200){
        var json=response.body;
        return productFromJson(json);
      }
      else{
        print("error:${response.body}");
      }
      return null;
   }
}