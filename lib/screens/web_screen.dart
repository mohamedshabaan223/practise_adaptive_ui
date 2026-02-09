import 'package:flutter/material.dart';
import 'package:task_adaptive_ui/core/app_colors.dart';
import 'package:task_adaptive_ui/widgets/custom_cantainer.dart';
import 'package:task_adaptive_ui/widgets/custom_card.dart';
import 'package:task_adaptive_ui/widgets/custom_container_works.dart';

class WebScreen extends StatelessWidget {
  const WebScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 50,
        toolbarHeight: 70,
        backgroundColor: AppColors.primaryColor,
        title: Text(
          'SignSight',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              'SignSight',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            SizedBox(height: size.height * 0.02),
            Text(
              'Breaking communication barriers with real-time sign language \n translation',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: AppColors.gray,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: size.height * 0.025),
            CustomCantainer(
              icon: true,
              containerColor: AppColors.primaryColor,
              iconData: Icons.photo_camera_outlined,
              label: 'Start Translating',
              iconAndLabel: AppColors.white,
            ),
            SizedBox(height: size.height * 0.03),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomCard(
                  width: size.width * .25,
                  height: size.height * .28,
                  icon: Icons.photo_camera_outlined,
                  title: 'Capture Signs ',
                  label:
                      'Use your camera to capture sign \n language in real-time ',
                ),
                SizedBox(width: size.width * 0.02),
                CustomCard(
                  width: size.width * .25,
                  height: size.height * .28,
                  icon: Icons.filter_list,
                  title: 'Text Translation ',
                  label: 'Convert signs to readable text \n instantly ',
                ),
                SizedBox(width: size.width * 0.02),
                CustomCard(
                  width: size.width * .25,
                  height: size.height * .28,
                  icon: Icons.volume_up,
                  title: 'Voice Output ',
                  label:
                      'Listen to spoken translations for \n better communication ',
                ),
              ],
            ),
            SizedBox(height: size.height * 0.03),
            CustomContainerWorks(
              width: size.width * 0.79,
              height: size.height * 0.4,
            ),
            SizedBox(height: size.height * 0.035),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomCantainer(
                containerColor: AppColors.primaryColor,
                iconData: Icons.photo_camera_outlined,
                label: 'Start Translating',
                iconAndLabel: AppColors.white,
              ),
              SizedBox(width: size.width * 0.02),
              CustomCantainer(
                
                icon: true,
                containerColor: AppColors.white,
                iconData: Icons.history,
                label: 'View History',
                iconAndLabel: AppColors.primaryColor,
              ),
              ],
            ),
            SizedBox(height: size.height * 0.05),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.backgroundColor,
        selectedItemColor: AppColors.primaryColor,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_camera_outlined),
            label: 'Translate',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }
}
