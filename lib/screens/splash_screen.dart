import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task_management_prac/data/controller/authController.dart';
import 'package:task_management_prac/screens/mainbottomholder.dart';
import 'package:task_management_prac/screens/sign_in.dart';
import 'package:task_management_prac/utilities/asset_file.dart';
import 'package:task_management_prac/widget/background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future moveToNext() async {
    await Future.delayed(Duration(seconds: 2));
    bool logged = await Authcontroller.isAlreadyLoggedIn();
    if (logged) {
      Authcontroller.getUserData();
      Navigator.pushReplacementNamed(context, Mainbottomholder.name);
    } else {
      Navigator.pushReplacementNamed(context, SignIn.name);
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    moveToNext();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Background(
        child: Center(child: SvgPicture.asset(AssetFile.logoSvg)),
      ),
    );
  }
}
