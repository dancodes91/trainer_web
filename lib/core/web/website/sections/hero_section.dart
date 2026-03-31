import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/config/theme.dart';
import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';
import 'package:get/get.dart';
import 'package:trainr/core/web/website/controllers/landing_controller.dart';

import '../../../../config/global.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<LandingController>();

    return Column(
      children: [
        // ─── MAIN HERO ───────────────────────────────────────────
        Container(
          width: 100.w,
          height: 120.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/background.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 13.w,vertical: 5.6.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ── LEFT CONTENT ──────────────────────────────────
                Expanded(
                  flex: 5,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Pill badge — "CANADA'S FITNESS HIRING PLATFORM — TORONTO, ON"
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 1.3.w, vertical: 0.6.h),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.3), width: 1),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              "assets/images/leaf.png",
                              width: 1.6.w,
                              height: 1.6.w,
                            ),
                            SizedBox(width: 0.5.w),
                            CustomText(
                              WebStrings.heroBadge,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 2.5.h),

                      // "Find Your"
                      Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: CustomText(
                          WebStrings.heroTitle,
                          fontSize: 60,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),

                      // "Perfect Fit." with rectangle behind "Perfect"
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              // Green rectangle highlight
                              Positioned.fill(
                                child: Image.asset(
                                  "assets/images/rectangle.png",
                                  fit: BoxFit.fill,
                                  filterQuality: FilterQuality.high,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 0.6.w, vertical: 0.3.h),
                                child: CustomText(
                                  "Perfect",
                                  fontSize: 65,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 1.w),
                          CustomText(
                            "Fit",
                            fontSize: 58,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                          CustomText(
                            ".",
                            fontSize: 60,
                            fontWeight: FontWeight.w900,
                            color:AppColors.option,
                          ),
                        ],
                      ),

                      SizedBox(height: 4.5.h),

                      // Subtitle
                      SizedBox(
                        width: 32.w,
                        child: CustomText(
                          WebStrings.heroSubtitle,
                          fontSize: 16,
                          fontWeight: FontWeight.w200,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                // ── RIGHT — MOBILE IMAGE ──────────────────────────
                Expanded(
                  flex: 5,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Image.asset(
                      "assets/images/mobile.png",
                      height: 250.h,
                      width: 250.h,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // ─── BOTTOM STATS BAR ────────────────────────────────────
        Container(
          width: 100.w,
          color: const Color(0xFF1E2A24),
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _statItem(WebStrings.stats1Title, WebStrings.stats1Sub),
              _statItem(WebStrings.stats2Title, WebStrings.stats2Sub),
              _statItem(WebStrings.stats3Title, WebStrings.stats3Sub),
              // Toronto with leaf
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/leaf.png",
                    width: 2.5.w,
                    height: 2.5.w,
                  ),
                  SizedBox(width: 0.8.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        "Toronto",
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                      CustomText(
                        "FOUNDED & BASED",
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF8A9098),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _statItem(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          value,
          fontSize: 25,
          fontWeight: FontWeight.w900,
          color: Color(0xFFCDEB98),
        ),
        CustomText(
          label,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Color(0xFF8A9098),
        ),
      ],
    );
  }
}