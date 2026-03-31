import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/config/theme.dart';
import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';

class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      color: AppColors.background,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 3.h,),
          // ── TITLE ─────────────────────────────────────────────
          Row(
            children: [
              CustomText(
                "How ",
                fontSize: 42,
                fontWeight: FontWeight.w900,
                color: AppColors.black,
              ),
              CustomText(
                "it",
                fontSize: 42,
                fontWeight: FontWeight.w900,
                color: AppColors.primary,
              ),
              CustomText(
                " works?",
                fontSize: 42,
                fontWeight: FontWeight.w900,
                color: AppColors.black,
              ),
            ],
          ),

          SizedBox(height: 1.5.h),

          // ── SUBTITLE ──────────────────────────────────────────
          CustomText(
            "Our streamlined process to get your studio staffed by next week.",
            fontSize: 15.6,
            fontWeight: FontWeight.w500,
            color: AppColors.grey,
          ),

          SizedBox(height: 9.h),

          // ── STEPS ROW ─────────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _stepItem(
                imagePath: "assets/logo/create_profile.png",
                number: "01",
                title: "CREATE PROFILE",
                description: "Sign up your studio in under 5 minutes.",
              ),
              _stepItem(
                imagePath: "assets/logo/ai_post.png",
                number: "02",
                title: "AI-POST OPENING",
                description: "Detail your requirements ",
              ),
              _stepItem(
                imagePath: "assets/logo/review_match.png",
                number: "03",
                title: "REVIEW MATCHES",
                description: "Filter by personality & certifications.",
              ),
              _stepItem(
                imagePath: "assets/logo/hire_pro.png",
                number: "04",
                title: "HIRE PRO",
                description: "Start training and grow your community.",
              ),
            ],
          ),
          SizedBox(height: 5.h,)
        ],
      ),
    );
  }
  Widget _stepItem({
    required String imagePath,
    required String number,
    required String title,
    required String description,
  }) {
    return SizedBox(
      width: 15.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stack — faded number behind, circle on top-left
          SizedBox(
            height: 6.w,
            width: 12.w,
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                // Faded large number — positioned right/center
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: Text(
                    number,
                    style: TextStyle(
                      fontSize: 58,
                      fontWeight: FontWeight.w900,
                      color: AppColors.primary.withValues(alpha: 0.15),
                      height: 1,
                    ),
                  ),
                ),

                // Dark green circle icon — on top left
                Positioned(
                  left: 100,
                  top: 20,
                  bottom: 0,
                  child: Container(
                    width: 3.w,
                    height: 3.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    padding: EdgeInsets.all(1.w),
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.contain,
                      height: 2.h,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 2.5.h),

          // Step title — ALL CAPS bold
          Padding(
            padding: const EdgeInsets.only(left: 70),
            child: CustomText(
              title,
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: AppColors.black,
            ),
          ),

          SizedBox(height: 1.2.h),

          // Description
          Padding(
            padding: const EdgeInsets.only(left: 70),
            child: CustomText(
              description,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.grey,
            ),
          ),
        ],
      ),
    );
  }
}