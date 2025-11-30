import 'package:cross_file/cross_file.dart';
import 'package:flutter/material.dart';

class Photopicker extends StatelessWidget {
  final XFile? pickedImage;

  const Photopicker({super.key, this.pickedImage});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        spacing: 8,
        children: [
          // Left grey box (Photo)
          Container(
            height: 50,
            width: 80,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomLeft: Radius.circular(8),
              ),
            ),
            alignment: Alignment.center,
            child: const Text('Photo'),
          ),

          // Right side text (file name or select photo)
          Expanded(
            child: Text(
              pickedImage == null ? 'Select photo' : pickedImage!.name,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
