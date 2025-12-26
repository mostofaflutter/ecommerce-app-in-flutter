import 'package:e_commerce_flutter/const/all_colors.dart';
import 'package:e_commerce_flutter/const/all_styles.dart';
import 'package:e_commerce_flutter/controllers/auth_controller.dart';
import 'package:e_commerce_flutter/widgets/Custom_Button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatefulWidget {
  SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  AuthController authController = Get.put(AuthController());

  TextEditingController userNameClt = TextEditingController();
  TextEditingController emailClt = TextEditingController();
  TextEditingController passwordClt = TextEditingController();

  bool _isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(15.0),
          width: Get.width,
          height: Get.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50.0,
                backgroundColor: AllColors.secondaryColors,
                child: Icon(
                  Icons.person,
                  color: AllColors.blackColors,
                  size: 60.0,
                ),
              ),
              SizedBox(height: 50.0),
              Container(
                width: Get.width,
                height: 300.0,
                decoration: BoxDecoration(
                  color: AllColors.primaryColors,
                  borderRadius: BorderRadius.circular(50.0),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Username
                    Container(
                      height: 60.0,
                      width: 350.0,
                      decoration: BoxDecoration(
                        color: AllColors.whiteColors,
                        borderRadius: BorderRadius.circular(50.0),
                      ),
                      child: TextField(
                        style: TextStyle(fontSize: 30.0),
                        controller: userNameClt,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.only(left: 15.0, top: 10.0),
                          hintText: 'UserName',
                          hintStyle: AllStyles.titleStyle,
                        ),
                      ),
                    ),
                    SizedBox(height: 12.0),

                    // Email
                    Container(
                      height: 60.0,
                      width: 350.0,
                      decoration: BoxDecoration(
                        color: AllColors.whiteColors,
                        borderRadius: BorderRadius.circular(50.0),
                      ),
                      child: TextField(
                        style: TextStyle(fontSize: 30.0),
                        controller: emailClt,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.only(left: 15.0, top: 10.0),
                          hintText: 'Email',
                          hintStyle: AllStyles.titleStyle,

                        ),
                      ),
                    ),
                    SizedBox(height: 12.0),

                    // Password with Hide/Show
                    Container(
                      height: 60.0,
                      width: 350.0,
                      decoration: BoxDecoration(
                        color: AllColors.whiteColors,
                        borderRadius: BorderRadius.circular(50.0),
                      ),
                      child: TextField(
                        style: TextStyle(fontSize: 25.0),
                        controller: passwordClt,
                        obscureText: _isPasswordHidden,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.only(left: 15.0, top: 10.0),
                          hintText: 'Password',
                          hintStyle: AllStyles.titleStyle,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordHidden
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.grey,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordHidden = !_isPasswordHidden;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.0),

              /// Signup Button
              CustomButton(
                height: 60.0,
                width: 200.0,
                color: AllColors.secondaryColors,
                label: 'SignUp',
                labelColor: AllColors.whiteColors,
                onTap: () {
                  if (userNameClt.text.isNotEmpty &&
                      emailClt.text.isNotEmpty &&
                      passwordClt.text.isNotEmpty) {
                    authController.SignUpUser(
                      userNameClt.text,
                      emailClt.text,
                      passwordClt.text,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

