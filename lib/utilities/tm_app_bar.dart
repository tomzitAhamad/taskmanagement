import 'package:flutter/material.dart';
import 'package:task_management_prac/data/controller/authController.dart';

import 'package:task_management_prac/screens/sign_in.dart';
import 'package:task_management_prac/screens/update_profile.dart';

class tmappbar extends StatelessWidget implements PreferredSizeWidget {
  bool fromUpdateProfile;
  tmappbar({super.key, this.fromUpdateProfile = false});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppBar(
      backgroundColor: Colors.green,
      title: GestureDetector(
        onTap: () {
          if (fromUpdateProfile) {
            return;
          } else {
            Navigator.pushNamed(context, UpdateProfile.name);
          }
        },
        child: Row(
          spacing: 12,
          children: [
            CircleAvatar(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Authcontroller.user?.fullName ?? '',
                  style: textTheme.bodyLarge?.copyWith(color: Colors.white),
                ),
                Text(
                  Authcontroller.user?.email ?? '',
                  style: textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            Authcontroller.clearData();
            Navigator.pushNamedAndRemoveUntil(
              context,
              SignIn.name,
              (predicate) => false,
            );
          },
          icon: Icon(Icons.logout),
        ),
      ],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
