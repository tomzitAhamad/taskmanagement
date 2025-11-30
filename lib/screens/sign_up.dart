import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_management_prac/data/server/network_caller.dart';
import 'package:task_management_prac/utilities/url.dart';

import 'package:task_management_prac/widget/background.dart';
import 'package:task_management_prac/widget/scaffoldMsg.dart';

class Signup extends StatefulWidget {
  static String name = '/sign_up';
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController emailEditingController = TextEditingController();
  TextEditingController firstNameEditingController = TextEditingController();
  TextEditingController lastNameEditingController = TextEditingController();
  TextEditingController mobileEditingController = TextEditingController();
  TextEditingController passwordEditingController = TextEditingController();
  GlobalKey<FormState> globalKey = GlobalKey<FormState>();
  bool signUpInProgress = false;
  void clickSignIn() {
    Navigator.pop(context);
  }

  void clearAllTextFilled() {
    emailEditingController.clear();
    firstNameEditingController.clear();
    lastNameEditingController.clear();
    mobileEditingController.clear();
    passwordEditingController.clear();
  }

  Future<void> signUp() async {
    signUpInProgress = true;
    setState(() {});
    Map<String, dynamic> responseBody = {
      "email": emailEditingController.text.trim(),
      "firstName": firstNameEditingController.text.trim(),
      "lastName": lastNameEditingController.text.trim(),
      "mobile": mobileEditingController.text.trim(),
      "password": passwordEditingController.text,
    };
    NetworkResponse networkResponse = await NetworkCaller.postRequest(
      Url.signUpUrl,
      body: responseBody,
    );
    clearAllTextFilled();

    signUpInProgress = false;
    setState(() {});
    if (networkResponse.isSuccessed) {
      Scaffoldmsg.showMassage(context, 'Registration done');
    } else {
      Scaffoldmsg.showMassage(context, networkResponse.errorMassage.toString());
    }
  }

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
                  'Join With Us',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: emailEditingController,
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Plz enter your email';
                    }
                    if (EmailValidator.validate(value!) == false) {
                      return 'Plz enter valid email';
                    }
                    return null;
                  },
                  decoration: InputDecoration(hintText: 'Email'),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: firstNameEditingController,
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Plz enter your first name';
                    }
                    return null;
                  },
                  decoration: InputDecoration(hintText: 'First name'),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: lastNameEditingController,
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Plz enter your last name';
                    }
                    return null;
                  },
                  decoration: InputDecoration(hintText: 'Last name'),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: mobileEditingController,
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Plz enter your mobile number';
                    }
                    return null;
                  },
                  decoration: InputDecoration(hintText: 'Mobile'),
                ),
                SizedBox(height: 8),

                TextFormField(
                  controller: passwordEditingController,
                  validator: (String? value) {
                    if (value?.isEmpty ?? true) {
                      return 'Plz enter your password';
                    }
                    return null;
                  },
                  decoration: InputDecoration(hintText: 'Password'),
                ),
                SizedBox(height: 10),
                Visibility(
                  visible: signUpInProgress == false,
                  replacement: Center(child: CircularProgressIndicator()),
                  child: FilledButton(
                    onPressed: () {
                      if (globalKey.currentState!.validate()) {
                        signUp();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Please fill up all fields')),
                        );
                      }
                    },
                    child: Icon(Icons.arrow_circle_right_rounded),
                  ),
                ),
                SizedBox(height: 10),
                Center(
                  child: Column(
                    children: [
                      RichText(
                        text: TextSpan(
                          style: TextStyle(color: Colors.black),
                          text: 'Have account?  ',
                          children: [
                            TextSpan(
                              recognizer: TapGestureRecognizer()
                                ..onTap = clickSignIn,
                              text: 'Sign In',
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
