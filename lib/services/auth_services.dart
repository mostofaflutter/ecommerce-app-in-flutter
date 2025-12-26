
import 'dart:convert';

import 'package:e_commerce_flutter/const/base_url.dart';
import 'package:http/http.dart'as http;
class AuthServices{
  Future<http.Response> SignUpUser (String userName,String email,String password,)async{
    String url = '${BaseUrl.baseUrl}users';
    Map body={
      "UserName":userName,
      "Email":email,
      "Password":password,};

    http.Response response=await http.post(Uri.parse(url),
        body: json.encode(body));
    return response;
  }

  Future<http.Response> SignInUser (String userName,String password,)async{
    String url = '${BaseUrl.baseUrl}auth/login';
    Map body={
      "UserName":userName,
      "Password":password,};

    http.Response response=await http.post(Uri.parse(url),
        body: json.encode(body));
    return response;
  }

  Future<http.Response> UsersUpdate (String userName,
      String email,String password,)async{
    int userId=1;
    String url = '${BaseUrl.baseUrl}users/${userId.toString()}';
    Map body={
      "UserName":userName,
      "Email":email,
      "Password":password,};

    http.Response response=await http.put(Uri.parse(url),
        body: json.encode(body));
    return response;
  }

  Future<http.Response> Userdelete (String userId)async{
    String url = '${BaseUrl.baseUrl}users/${userId.toString()}';
    http.Response response=await http.delete(Uri.parse(url),);
    return response;
  }

}
