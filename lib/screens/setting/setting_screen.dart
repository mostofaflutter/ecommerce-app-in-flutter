
import 'package:e_commerce_flutter/controllers/auth_controller.dart';
import 'package:e_commerce_flutter/screens/setting/users_update_screen.dart';
import 'package:e_commerce_flutter/screens/setting/users_update_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  AuthController authController=Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Card( child: ListTile(
              onTap: (){
                Get.to(UsersUpdateScreen());
              },
              leading: Icon(Icons.edit),
              title: Text('profile update'),
            ),),
            SizedBox(height: 10.0,),
            Card( child: ListTile(
              onTap: (){
                String userId='1';
                authController.Userdelete(userId);
              },
              leading: Icon(Icons.delete,color: Colors.red,),
              title: Text('account delete',),
            ),),
          ],
        ),
      ),
    );
  }
}
