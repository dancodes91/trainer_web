import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/config/global.dart';
import 'package:trainr/config/theme.dart';
import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';
import 'package:trainr/core/mobile/common/widgets/custom_button.dart';
import 'package:get/get.dart';
import 'package:trainr/core/web/website/controllers/landing_controller.dart';

class HerorSection extends StatelessWidget {
  const HerorSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LandingController>();
    return Container(
      width: 100.w,
      color: AppColors.primary,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: CustomText(
                    WebStrings.heroBadge,
                    color: AppColors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 3.h),
                CustomText(
                  WebStrings.heroTitle,
                  color: AppColors.white,
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  height: 1.1,
                ),
                SizedBox(height: 3.h),
                SizedBox(
                  width: 35.w,
                  child: CustomText(
                    WebStrings.heroSubtitle,
                    color: AppColors.white.withOpacity(0.9),
                    fontSize: 18,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 5.h),
                CustomButton(
                  text: "Get Started",
                  onPressed: controller.scrollToEvolveSection,
                  backgroundColor: AppColors.option,
                  textColor: AppColors.primary,
                  width: 15.w,
                  height: 6.h,
                  fontSize: 16,
                  borderRadius: 8,
                ),
              ],
            ),
          ),
          // Right side Image
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: Image.asset(
                'assets/images/banner.png',
                fit: BoxFit.contain,
                height: 60.h,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
