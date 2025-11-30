import 'package:flutter/material.dart';
import 'package:task_management_prac/screens/add_new_task.dart';
import 'package:task_management_prac/screens/forgotpassword_email.dart';
import 'package:task_management_prac/screens/forgotpassword_otp.dart';
import 'package:task_management_prac/screens/mainbottomholder.dart';
import 'package:task_management_prac/screens/sign_in.dart';
import 'package:task_management_prac/screens/sign_up.dart';
import 'package:task_management_prac/screens/splash_screen.dart';
import 'package:task_management_prac/screens/update_profile.dart';

class TaskManagement extends StatelessWidget {
  const TaskManagement({super.key});

  static final GlobalKey<NavigatorState> navContext =
      GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navContext,
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        inputDecorationTheme: InputDecorationTheme(
          contentPadding: EdgeInsets.symmetric(horizontal: 10),
          fillColor: Colors.white,
          filled: true,
          hintStyle: TextStyle(
            fontSize: 18,
            color: Colors.grey,
            fontWeight: FontWeight.w600,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            fixedSize: Size.fromWidth(double.maxFinite),
            padding: EdgeInsets.all(12),
            backgroundColor: Colors.green,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      routes: <String, WidgetBuilder>{
        '/': (_) => SplashScreen(),
        SignIn.name: (_) => SignIn(),
        Signup.name: (_) => Signup(),
        ForgotpasswordEmail.name: (_) => ForgotpasswordEmail(),
        ForgotpasswordOtp.name: (_) => ForgotpasswordOtp(),
        Mainbottomholder.name: (_) => Mainbottomholder(),
        UpdateProfile.name: (_) => UpdateProfile(),
        AddNewTask.name: (_) => AddNewTask(),
      },

      initialRoute: '/',
    );
  }
}
