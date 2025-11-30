import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_management_prac/data/controller/authController.dart';
import 'package:task_management_prac/data/model/user_model.dart';
import 'package:task_management_prac/utilities/tm_app_bar.dart';
import 'package:task_management_prac/widget/background.dart';
import 'package:task_management_prac/widget/photoPicker.dart';

class UpdateProfile extends StatefulWidget {
  static final name = '/update';
  UpdateProfile({super.key});

  @override
  State<UpdateProfile> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {
  final GlobalKey<FormState> globalKey = GlobalKey<FormState>();

  TextEditingController emailTEController = TextEditingController();
  TextEditingController firstNameTEController = TextEditingController();
  TextEditingController lastNameTEController = TextEditingController();
  TextEditingController mobileTEController = TextEditingController();
  TextEditingController passwordTEController = TextEditingController();

  XFile? picked;
  final ImagePicker imagePicker = ImagePicker();

  Future<void> pickedImage() async {
    XFile? image = await imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      picked = image;
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    UserModel userModel = Authcontroller.user!;
    emailTEController.text = userModel.email;
    firstNameTEController.text = userModel.firstName;
    lastNameTEController.text = userModel.lastName;
    mobileTEController.text = userModel.mobile;
  }

  _onTabSignUpButton() {
    if (globalKey.currentState!.validate()) {
      // Final submit here
    } else {
      return 'Fill the form';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: tmappbar(fromUpdateProfile: true),
      body: Background(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: globalKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 26),

                Text(
                  'Update profiles',
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                const SizedBox(height: 8),

                // PHOTO PICKER (fixed)
                GestureDetector(
                  onTap: pickedImage,
                  child: Photopicker(pickedImage: picked),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  enabled: false,
                  controller: emailTEController,
                  decoration: const InputDecoration(hintText: 'Email'),
                ),

                TextFormField(
                  controller: firstNameTEController,
                  validator: (value) {
                    if (value!.trim().isEmpty) {
                      return 'Enter your first name';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(hintText: 'First name'),
                ),

                TextFormField(
                  controller: lastNameTEController,
                  validator: (value) {
                    if (value!.trim().isEmpty) {
                      return 'Enter your last name';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(hintText: 'Last name'),
                ),

                TextFormField(
                  controller: mobileTEController,
                  validator: (value) {
                    if (value!.trim().isEmpty) {
                      return 'Enter your mobile number';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(hintText: 'Mobile'),
                ),

                TextFormField(
                  controller: passwordTEController,
                  obscureText: true,
                  validator: (value) {
                    if (value!.isNotEmpty && value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(hintText: 'Password'),
                ),

                const SizedBox(height: 8),

                FilledButton(
                  onPressed: _onTabSignUpButton,
                  child: const Icon(Icons.arrow_circle_right_rounded),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
