import 'package:flutter/material.dart';
import 'package:task_adaptive_ui/core/app_colors.dart';

class CustomContainerWorks extends StatelessWidget {
  const CustomContainerWorks({super.key});

  @override
  Widget build(BuildContext context) {
     Size size = MediaQuery.of(context).size;
    return Container(
width: size.width*0.83,
height: size.height*0.33,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Text(
                        'How It Works ',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),
                      Text(
                        '1. Point your camera at sign \n language gestures ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.gray,
                        ),
                      ),
                       SizedBox(height: size.height * 0.01),
                      Text(
                        '2. Press and hold the record button \n to capture signs',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.gray,
                        ),
                      ),
                       SizedBox(height: size.height * 0.01),
                      Text(
                        '3. View the translation as text or \n listen to voice output',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.gray,
                        ),
                        
                      ),
                       SizedBox(height: size.height * 0.01),
                      Text(
                        '4. All translations are saved in your',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.gray,
                        ),),
                        RichText(text: TextSpan(
                          children: [
                            TextSpan(text:' History',  style: TextStyle(
                          decoration: TextDecoration.underline,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.historyColor,
                        ), ),
                         TextSpan(text:' for future reference',  style: TextStyle(
                          
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.gray,
                        ), )
                          ]
                        ))
                       
        ],),
      ),
    );
  }
}