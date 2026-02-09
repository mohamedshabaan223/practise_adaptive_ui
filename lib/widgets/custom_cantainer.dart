import 'package:flutter/material.dart';
import 'package:task_adaptive_ui/core/app_colors.dart';

class CustomCantainer extends StatelessWidget {
  const CustomCantainer({
    super.key,
    this.icon = false,
    required this.containerColor,
    required this.label,
    required this.iconData, required this.iconAndLabel, 
  });
  final bool icon;
  final Color containerColor;
  final String label;
  final IconData iconData;
  final Color iconAndLabel;
  

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: AppColors.primaryColor, width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: iconAndLabel,
            ),
          ),
          SizedBox(width: icon? size.width* 0.02 : size.width*0.0),
          icon ? Icon(iconData, color: iconAndLabel) : Container(),
        ],
      ),
    );
  }
}
