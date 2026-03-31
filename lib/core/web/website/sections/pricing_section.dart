import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/config/theme.dart';
import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';

class PricingSection extends StatelessWidget {
  const PricingSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      width: 100.w,
      color: const Color(0xFFF4F5F2),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 5.w : 10.w,
        vertical: isMobile ? 5.h : 8.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ── TITLE ───────────────────────────────────────────
          CustomText(
            "Simple Pricing.",
            fontSize: isMobile ? 28 : 40,
            fontWeight: FontWeight.w900,
            color: AppColors.black,
            textAlign: TextAlign.center,
          ),
          CustomText(
            "No Strings Attached.",
            fontSize: isMobile ? 28 : 40,
            fontWeight: FontWeight.w900,
            color: AppColors.primary,
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 1.h),

          CustomText(
            "Cancel any time. No hidden recruitment fees.",
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: AppColors.grey,
            textAlign: TextAlign.center,
          ),

          SizedBox(height: isMobile ? 4.h : 6.h),

          // ── CARDS ────────────────────────────────────────────
          isMobile
              ? Column(
            children: [
              _starterCard(isMobile),
              SizedBox(height: 3.h),
              _growthCard(isMobile),
            ],
          )
              : IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _starterCard(isMobile),
                SizedBox(width: 3.w),
                _growthCard(isMobile),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── STARTER CARD ─────────────────────────────────────────────
  Widget _starterCard(bool isMobile) {
    return Container(
      width: isMobile ? 90.w : 25.w,
      padding: EdgeInsets.all(isMobile ? 5.w : 2.5.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            "STARTER",
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.grey,
            textAlign: TextAlign.left,
          ),

          SizedBox(height: 0.8.h),

          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              CustomText(
                "\$89",
                fontSize: 44,
                fontWeight: FontWeight.w900,
                color: AppColors.black,
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8, left: 4),
                child: CustomText(
                  "/mo CAD",
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.grey,
                ),
              ),
            ],
          ),

          SizedBox(height: 3.h),

          _featureRow("2 Active Job Posts", false),
          SizedBox(height: 1.2.h),
          _featureRow("Unlimited Inbound Apps", false),
          SizedBox(height: 1.2.h),
          _featureRow("Basic Matching Engine", false),

          SizedBox(height: 4.h),

          // Outline button
          SizedBox(
            width: double.infinity,
            height: 5.5.h,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.grey.shade300, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: CustomText(
                "Select Starter",
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── GROWTH CARD ──────────────────────────────────────────────
  Widget _growthCard(bool isMobile) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: isMobile ? 90.w : 25.w,
          padding: EdgeInsets.all(isMobile ? 5.w : 3.5.w),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 1.h),

              CustomText(
                "GROWTH",
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.option,
                textAlign: TextAlign.left,
              ),

              SizedBox(height: 0.8.h),

              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CustomText(
                    "\$69",
                    fontSize: 44,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8, left: 4),
                    child: CustomText(
                      "/mo CAD*",
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.white60,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 0.5.h),

              CustomText(
                "*INTRO RATE FOR FIRST 6 MONTHS",
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: Colors.white38,
              ),

              SizedBox(height: 3.h),

              _featureRow("5 Active Job Posts", true),
              SizedBox(height: 1.2.h),
              _featureRow("Personality Match Scoring", true),
              SizedBox(height: 1.2.h),
              _featureRow("Geo-Targeted Boost", true),
              SizedBox(height: 1.2.h),
              _featureRow("Concierge Audition Booking", true),

              SizedBox(height: 4.h),

              // Light green button
              SizedBox(
                width: double.infinity,
                height: 5.5.h,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.option,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: CustomText(
                    "Go Growth Plan",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),

        // "MOST POPULAR" badge — top right
        Positioned(
          top: -1.5.h,
          right: 8.5.w,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 0.5.h),
            decoration: BoxDecoration(
              color: AppColors.option,
              borderRadius: BorderRadius.circular(50),
            ),
            child: CustomText(
              "MOST POPULAR",
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }

  // ── FEATURE ROW ──────────────────────────────────────────────
  Widget _featureRow(String text, bool highlight) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: highlight
                ? AppColors.option.withValues(alpha: 0.2)
                : AppColors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.check,
            size: 13,
            color: highlight ? AppColors.option : AppColors.primary,
          ),
        ),
        SizedBox(width: 1.w),
        CustomText(
          text,
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: highlight ? Colors.white : AppColors.black,
        ),
      ],
    );
  }
}