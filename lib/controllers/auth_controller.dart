
import 'package:e_commerce_flutter/services/auth_services.dart';
import 'package:get/get.dart';
import 'package:http/http.dart'as http;

class AuthController extends GetxController{
  AuthServices authServices=AuthServices();
  SignUpUser(String userName,String email, String password)async{
    try{
      http.Response response= await authServices.SignUpUser(userName,
          email, password);
      print('code:${response.statusCode}');
      if (response.statusCode==201){
        print("user Created Successfully");
      }
      else{
        print("something went wrong ${response.statusCode}");
      }

    }catch(e){
      print(e.toString());
    }
  }

  SignInUser(String userName, String password)async{
    try{
      http.Response response= await authServices.SignInUser(userName,password);
      print('code:${response.statusCode}');
      if (response.statusCode==200){
        print("user login Successfully");
      }
      else{
        print("something went wrong ${response.statusCode}");
      }

    }catch(e){
      print(e.toString());
    }
  }

  UsersUpdate(String userName,String email, String password)async{
    try{
      http.Response response= await authServices.UsersUpdate(userName,email,password);
      print('code:${response.statusCode}');
      if (response.statusCode==200){
        print("user update Successfully");
      }
      else{
        print("something went wrong ${response.statusCode}");
      }

    }catch(e){
      print(e.toString());
    }
  }

  Userdelete(String userId)async{
    try{
      http.Response response= await authServices.Userdelete(userId);
      print('code:${response.statusCode}');
      if (response.statusCode==200){
        print("user delete Successfully");
      }
      else{
        print("something went wrong ${response.statusCode}");
      }

    }catch(e){
      print(e.toString());
    }
  }

}