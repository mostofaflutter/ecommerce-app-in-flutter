import 'package:http/http.dart'as http;
import '../const/base_url.dart';

class ProductServices{
  Future<http.Response> getProducts()async{
    String url = '${BaseUrl.baseUrl}products';
    http.Response response=await http.get(Uri.parse(url),);
    return response;
  }
}