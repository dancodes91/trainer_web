import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/config/theme.dart';
import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';
import 'package:trainr/config/global.dart';

class FeaturesSection extends StatefulWidget {
  const FeaturesSection({super.key});

  @override
  State<FeaturesSection> createState() => _FeaturesSectionState();
}

class _FeaturesSectionState extends State<FeaturesSection> {
  int _selectedCardIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
      child: Column(
        children: [
          SizedBox(height: 4.h),
          // ── TITLE ─────────────────────────────────────────────
          CustomText(
            WebStrings.featuresTitle.split('\n')[0],
            fontSize: 48,
            fontWeight: FontWeight.w900,
            color: AppColors.black,
            textAlign: TextAlign.center,
          ),
          CustomText(
            WebStrings.featuresTitle.split('\n')[1],
            fontSize: 48,
            fontWeight: FontWeight.w900,
            color: AppColors.primary,
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 2.h),

          // ── SUBTITLE ──────────────────────────────────────────
          SizedBox(
            width: 38.w,
            child: CustomText(
              WebStrings.featuresSub,
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: AppColors.grey,
              textAlign: TextAlign.center,
            ),
          ),

          SizedBox(height: 15.h),

          // ── THREE FEATURE CARDS ───────────────────────────────
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _featureCard(
                  index: 0,
                  imagePath: "assets/images/hyper_local.png",
                  title: "Hyper-Local Experts",
                  description:
                  "We only show you trainers living near your studio. Eliminate transit delays and ensure 6 AM reliability.",
                ),
                SizedBox(width: 5.w),
                _featureCard(
                  index: 1,
                  imagePath: "assets/images/culture_first.png",
                  title: "Culture-First Search",
                  description:
                  "Filter by energy levels and \"vibe.\" Find instructors that don't just teach—they lead your community.",
                ),
                SizedBox(width: 5.w),
                _featureCard(
                  index: 2,
                  imagePath: "assets/images/instantly_verified.png",
                  title: "Instantly Verified",
                  description:
                  "Every trainer profile is pre-vetted for certifications, insurance, and professional standing in the GTA.",
                ),
              ],
            ),
          ),
          SizedBox(height: 9.h),
        ],
      ),
    );
  }

  Widget _featureCard({
    required int index,
    required String imagePath,
    required String title,
    required String description,
  }) {
    bool isSelected = _selectedCardIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCardIndex = index;
        });
      },
      child: SizedBox(
        width: 20.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon box with dynamic color based on selection
            Container(
              width: 15.h,
              height: 15.h,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(18),
              ),
              padding: EdgeInsets.all(2.5.w),
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
                height: 2.h,
                color: isSelected ? Colors.white : null,
              ),
            ),

            SizedBox(height: 3.h),

            // Title
            CustomText(
              title,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color:  AppColors.black,
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 1.h),

            // Description
            CustomText(
              description,
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppColors.grey,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}