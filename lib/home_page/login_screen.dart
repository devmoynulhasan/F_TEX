import 'package:f_tax/config/app_colors.dart';
import 'package:f_tax/config/imagesUrl.dart';
import 'package:f_tax/forget_passward/forget_passward_screen.dart';
import 'package:f_tax/home_page/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    return Scaffold(

      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFDBE8E1),
              Color(0xFFFFFFFF),
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: Get.height*0,),
              SizedBox(
                height: Get.height*0.25,
                child: Image.asset(
                  ImagesLink.greenLogo,
                  height: 500,
                  width: 200,
                ),
              ),
              SizedBox(height: 10),
              Container(
                height: 600,
                width: Get.width*0.95,
                color: Color(0xFFFFFFFF),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(padding: EdgeInsets.only(top: 20)),
                    Text(
                      'Log In',
                      style: TextStyle(
                        color: AppColors.bgColor,
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text('Create our account and log in our app'),
                    SizedBox(height: 16),
                    Padding(padding: EdgeInsets.all(15)),
                    Form(
                      key: _formKey,
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          children: [
                            // Email TextField with validation
                            Obx(() {
                              return TextFormField(
                                decoration: InputDecoration(
                                  hintText: 'email',
                                  labelText: 'Email',
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15)),
                                ),
                                initialValue: controller.email.value,
                                onChanged: (value) {
                                  controller.email.value = value;
                                },
                                validator: controller.validateEmail,
                              );
                            }),
                            SizedBox(height: 16),

                            // Password TextField with validation
                            Obx(() {
                              return TextFormField(
                                obscureText: true,
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15)),
                                ),
                                initialValue: controller.password.value,
                                onChanged: (value) {
                                  controller.password.value = value;
                                },
                                validator: controller.validatePassword,
                              );
                            }),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Remember Me Checkbox
                                Obx(() {
                                  return Row(
                                    children: [
                                      Checkbox(
                                        value: controller.isRememberMeChecked.value,
                                        onChanged: controller.toggleRememberMe,
                                      ),
                                      Text('Remember Me'),
                                    ],
                                  );
                                }),
                                GestureDetector(
                                  onTap: () {
                                    // Check if email is empty
                                    if (controller.email.value.isEmpty) {
                                      // If email is empty, show error snackbar
                                      Get.snackbar(
                                        'Error',
                                        'Please enter a valid email before proceeding.',
                                        snackPosition: SnackPosition.TOP,
                                        backgroundColor: Colors.red.withOpacity(0.8),
                                        colorText: Colors.white,
                                        duration: Duration(seconds: 2),
                                      );
                                    } else {
                                      // Navigate to ForgetPasswordScreen if email is valid
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ForgetPasswordScreen(),
                                        ),
                                      );
                                    }
                                  },
                                  child: TextButton(
                                    onPressed: () {
                                      // Check if email is empty
                                      if (controller.email.value.isEmpty) {
                                        // If email is empty, show error snackbar
                                        Get.snackbar(
                                          'Error',
                                          'Please enter a valid email before proceeding.',
                                          snackPosition: SnackPosition.TOP,
                                          backgroundColor: Colors.red.withOpacity(0.8),
                                          colorText: Colors.white,
                                          duration: Duration(seconds: 2),
                                        );
                                      } else {
                                        // Navigate to ForgetPasswordScreen if email is valid
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ForgetPasswordScreen(),
                                          ),
                                        );
                                      }
                                    },
                                    child: Text(
                                      'Forget password?',
                                      style: TextStyle(
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ),
                                )

                              ],
                            ),
                            SizedBox(height: 16),

                            // Submit Button
                            ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  controller.login(context);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(double.infinity, 60),
                                padding: EdgeInsets.symmetric(vertical: 16),
                              ),
                              child: Text('Login'),
                            ),

                            SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Divider(
                                  color: Colors.black,
                                  thickness: 1,
                                  endIndent: 10,
                                ),
                                Text(
                                  'or',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Divider(
                                  color: Colors.black,
                                  thickness: 1,
                                  indent: 10,
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                // Handle button press here
                              },
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                                side: BorderSide(color: Color(0xFFEFF0F6), width: 2),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(ImagesLink.google),
                                  SizedBox(width: 10),
                                  Text(
                                    'Sign in with Google',
                                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

