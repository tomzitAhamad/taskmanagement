import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_management_prac/screens/forgotpassword_otp.dart';
import 'package:task_management_prac/widget/background.dart';

class ForgotpasswordEmail extends StatefulWidget {
  static String name = 'forgotEmail';
  const ForgotpasswordEmail({super.key});

  @override
  State<ForgotpasswordEmail> createState() => _ForgotpasswordEmailState();
}

class _ForgotpasswordEmailState extends State<ForgotpasswordEmail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Background(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 26),
              Text(
                'Your Email Address',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                'A 6 digits verification OTP will be sent to your email address',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              SizedBox(height: 8),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Email',
                  hintStyle: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),

              SizedBox(height: 8),
              FilledButton(
                onPressed: () {
                  Navigator.pushNamed(context, ForgotpasswordOtp.name);
                },
                child: Icon(Icons.arrow_circle_right_rounded),
              ),
              SizedBox(height: 0),
              Center(
                child: Column(
                  children: [
                    SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                        text: "Have account? ",
                        children: [
                          TextSpan(
                            text: 'Sign In',
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.pop(context);
                              },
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
    );
  }
}
