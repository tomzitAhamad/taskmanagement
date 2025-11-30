import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_management_prac/data/controller/authController.dart';

import 'package:task_management_prac/data/model/user_model.dart';
import 'package:task_management_prac/data/server/network_caller.dart';
import 'package:task_management_prac/screens/forgotpassword_email.dart';
import 'package:task_management_prac/screens/mainbottomholder.dart';
import 'package:task_management_prac/screens/sign_up.dart';
import 'package:task_management_prac/utilities/url.dart';
import 'package:task_management_prac/widget/background.dart';
import 'package:task_management_prac/widget/scaffoldMsg.dart';

class SignIn extends StatefulWidget {
  static String name = 'sign_in';
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  bool signInProgress = false;
  void signInCase() {
    if (globalKey.currentState!.validate()) {
      signInPost();
    } else {
      Scaffoldmsg.showMassage(context, 'Fill all');
    }
  }

  void singUpCase() {
    Navigator.pushNamed(context, Signup.name);
  }

  Future<void> signInPost() async {
    signInProgress = true;
    setState(() {});
    Map<String, dynamic> responseBody = {
      "email": emailEditingController.text.trim(),
      "password": passEditingController.text,
    };
    NetworkResponse networkResponse = await NetworkCaller.postRequest(
      Url.signInUrl,
      body: responseBody,
    );
    signInProgress = false;
    setState(() {});
    if (networkResponse.isSuccessed) {
      UserModel usermodel = UserModel.fromJson(networkResponse.body['data']);
      String token = networkResponse.body['token'];
      Authcontroller.saveUserData(token, usermodel);
      Navigator.pushReplacementNamed(context, Mainbottomholder.name);
    } else {
      Scaffoldmsg.showMassage(context, networkResponse.errorMassage.toString());
    }
  }

  void forgotPasswordCase() {}
  GlobalKey<FormState> globalKey = GlobalKey<FormState>();
  TextEditingController emailEditingController = TextEditingController();
  TextEditingController passEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Background(
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          key: globalKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(padding: EdgeInsets.symmetric(vertical: 40)),
                Text(
                  'Get Started With',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: emailEditingController,
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter your email';
                    }
                    if (EmailValidator.validate(value!) == false) {
                      return 'Enter your valid email';
                    }
                    return null;
                  },
                  decoration: InputDecoration(hintText: 'Email'),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: passEditingController,
                  validator: (String? value) {
                    if (value?.isEmpty ?? true) {
                      return 'Enter your password';
                    }
                    if (value!.length < 6) {
                      return 'Password must be 6 charecters';
                    }
                  },
                  decoration: InputDecoration(hintText: 'Password'),
                ),
                SizedBox(height: 10),
                Visibility(
                  visible: signInProgress == false,
                  replacement: Center(child: CircularProgressIndicator()),
                  child: FilledButton(
                    onPressed: signInCase,
                    child: Icon(Icons.arrow_circle_right_rounded),
                  ),
                ),
                SizedBox(height: 10),
                Center(
                  child: Column(
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            ForgotpasswordEmail.name,
                          );
                        },
                        child: Text(
                          'Forgot Password? ',
                          style: TextStyle(fontSize: 15),
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          style: TextStyle(color: Colors.black),
                          text: 'Already have an account?  ',
                          children: [
                            TextSpan(
                              recognizer: TapGestureRecognizer()
                                ..onTap = singUpCase,
                              text: 'Sign Up',
                              style: TextStyle(color: Colors.green),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
