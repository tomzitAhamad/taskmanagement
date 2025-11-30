import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:task_management_prac/screens/sign_in.dart';
import 'package:task_management_prac/widget/background.dart';

class ForgotpasswordOtp extends StatefulWidget {
  static final name = 'forgotOtp';
  const ForgotpasswordOtp({super.key});

  @override
  State<ForgotpasswordOtp> createState() => _ForgotpasswordOtpState();
}

class _ForgotpasswordOtpState extends State<ForgotpasswordOtp> {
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
                'OTP Verification',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                'A 6 digits varification OTP has been sent to your email address',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              SizedBox(height: 8),
              PinCodeTextField(
                keyboardType: TextInputType.number,
                length: 6,
                obscureText: false,
                animationType: AnimationType.fade,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(5),
                  fieldHeight: 50,
                  fieldWidth: 40,

                  // ✅ Fill colors (backgrounds)
                  activeFillColor: Colors.white,
                  inactiveFillColor: Colors.white,
                  selectedFillColor: Colors.white,

                  // ✅ Border colors
                  activeColor:
                      Colors.green, // When user types or the box is active
                  selectedColor: Colors.green, // When focused
                  inactiveColor: Colors.red, // When not selected
                ),
                animationDuration: const Duration(milliseconds: 300),
                backgroundColor: Colors.transparent,
                enableActiveFill: true,
                appContext: context,
              ),

              SizedBox(height: 8),
              FilledButton(
                onPressed: () {},
                child: Text(
                  'Verify',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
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
                                Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  SignIn.name,
                                  (predicate) => false,
                                );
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
