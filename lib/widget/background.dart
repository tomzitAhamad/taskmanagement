import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task_management_prac/utilities/asset_file.dart';

class Background extends StatelessWidget {
  final Widget child;
  const Background({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset(
          AssetFile.backgroundSvg,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        SafeArea(child: child),
      ],
    );
  }
}
