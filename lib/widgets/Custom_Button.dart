
import 'package:e_commerce_flutter/const/all_colors.dart';
import 'package:e_commerce_flutter/const/all_sizes.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  double height;
  double width;
  Color color;
  String label;
  Color ?labelColor=AllColors.blackColors;
  VoidCallback onTap;
  CustomButton(
      {super.key, required this.height,
        required this.width,
        required this.color,
        required this.label,
        required this.onTap,
        this.labelColor,
      });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(50.0),
        ),
        child: Center(
          child: Text(label,style: TextStyle(color:labelColor,
              fontSize: AllSizes.large),),
        ),
      ),
    );
  }
}
