import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/config/theme.dart';
import 'package:trainr/config/global.dart';
import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      width: 100.w,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: isMobile? 0.h: 6.h,),
          // ── TOP SECTION ───────────────────────────────────────
          Container(
            width: 100.w,
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 5.w : 10.w,
              vertical: isMobile ? 4.h : 4.h,
            ),
            child: isMobile
                ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _topLeft(isMobile),
                SizedBox(height: 3.h),
                _featuredQuoteCard(isMobile),
              ],
            )
                : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 5, child: _topLeft(isMobile)),
                SizedBox(width: 6.w),
                // Divider line for web
                if (!isMobile)
                  Container(
                    height: 200,
                    width: 2,
                    color: Colors.grey.shade200,
                  ),
                SizedBox(width: 3.w),
                Expanded(flex: 5, child: _featuredQuoteCard(isMobile)),
              ],
            ),
          ),

          // ── BOTTOM SECTION ────────────────────────────────────
          Container(
            width: 100.w,
            color: Colors.white,
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 5.w : 10.w,
              vertical: isMobile ? 4.h : 3.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: isMobile? 0.h: 2.h,),

                // Title
                CustomText(
                  WebStrings.testimonialsTitle,
                  fontSize: isMobile ? 26 : 32,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF2F3F00),
                ),

                SizedBox(height: 0.9.h),

                // Star rating
                Row(
                  children: [
                    ...List.generate(
                      5,
                          (i) => Icon(
                        Icons.star,
                        color: AppColors.option,
                        size: 15,
                      ),
                    ),
                    SizedBox(width: 1.w),
                    CustomText(
                      "4.9/5 Rating",
                      fontSize: 11,
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),

                SizedBox(height: 4.h),

                // Three cards
                isMobile
                    ? Column(
                  children: [
                    _bottomCard(
                      quote:
                      "I rank our hiring time by 60%. We found five incredible Pilates instructors within a week who perfectly fit our studio vibe.",
                      name: "Sarah Chen",
                      studio: "Owner, Community Tennis",
                      highlight: false,
                      isMobile: isMobile,
                    ),
                    SizedBox(height: 2.h),
                    _bottomCard(
                      quote:
                      "The quality of talent on this platform is unmatched. Being able to see video intros before the first interview is a game-changer for our team.",
                      name: "Marcus Thorne",
                      studio: "Head Coach, Elite Performance",
                      highlight: true,
                      isMobile: isMobile,
                    ),
                    SizedBox(height: 2.h),
                    _bottomCard(
                      quote:
                      "Finally, a hiring tool that understands the fitness industry. The localised nature of the platform makes it our go-to for expansion hiring.",
                      name: "Elena Rodriguez",
                      studio: "Founder, Bloom Yoga Collective",
                      highlight: false,
                      isMobile: isMobile,
                    ),
                  ],
                )
                    : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _bottomCard(
                          quote:
                          "I rank our hiring time by 60%. We found five incredible Pilates instructors within a week who perfectly fit our studio vibe.",
                          name: "Sarah Chen",
                          studio: "Owner, Community Tennis",
                          highlight: false,
                          isMobile: isMobile,
                        ),
                      ),
                      Expanded(
                        child: _bottomCard(
                          quote:
                          "The quality of talent on this platform is unmatched. Being able to see video intros before the first interview is a game-changer for our team.",
                          name: "Marcus Thorne",
                          studio: "Head Coach, Elite Performance",
                          highlight: true,
                          isMobile: isMobile,
                        ),
                      ),
                      Expanded(
                        child: _bottomCard(
                          quote:
                          "Finally, a hiring tool that understands the fitness industry. The localised nature of the platform makes it our go-to for expansion hiring.",
                          name: "Elena Rodriguez",
                          studio: "Founder, Bloom Yoga Collective",
                          highlight: false,
                          isMobile: isMobile,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── TOP LEFT ─────────────────────────────────────────────────
  Widget _topLeft(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // "Member Stories" pill
        Container(
          padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 1.5.h),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(50),
          ),
          child: CustomText(
            "Member Stories",
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
          ),
        ),

        SizedBox(height: 2.2.h),

        // "Trusted by Toronto's" — black
        // "Top Fitness Hubs." — green
        CustomText(
          "Trusted by Toronto's",
          fontSize: isMobile ? 28 : 36,
          fontWeight: FontWeight.w900,
          color: AppColors.black,
        ),
        CustomText(
          "Top Fitness Hubs.",
          fontSize: isMobile ? 28 : 36,
          fontWeight: FontWeight.w900,
          color: AppColors.primary,
        ),

        SizedBox(height: 1.5.h),

        SizedBox(
          width: isMobile ? 85.w : 32.w,
          child: CustomText(
            "From first-timers to experienced athletes — our members share how Fitvive changed their journey.",
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade500,
          ),
        ),

        SizedBox(height: 3.h),

        // Prev / Next arrows
        Row(
          children: [
            _arrowButton(Icons.arrow_back, () {}, isMobile),
            SizedBox(width: 1.w),
            _arrowButton(Icons.arrow_forward, () {}, isMobile),
          ],
        ),
      ],
    );
  }

  // ── FEATURED QUOTE CARD ──────────────────────────────────────
  Widget _featuredQuoteCard(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Large double quote mark
        CustomText(
          "\u201c\u201c",
          fontSize: 48,
          fontWeight: FontWeight.w900,
          color: AppColors.black,
        ),

        SizedBox(height: 1.h),

        CustomText(
          "Before joining Fitvive, I struggled with staying consistent. The structured programs and trainer support helped me stay focused and drop 6kg while building real strength.",
          fontSize: 14,
          fontWeight: FontWeight.w800,
          color: AppColors.black,
        ),

        SizedBox(height: 3.h),

        // Avatar + stars inline
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: const AssetImage("assets/images/baba.png"),
            ),
            SizedBox(width: 1.5.w),
            Row(
              children: List.generate(
                5,
                    (i) => Icon(Icons.star, color: AppColors.primary, size: 16),
              ),
            ),
          ],
        ),
      ],
    );
  }
// ── BOTTOM CARD ──────────────────────────────────────────────
  Widget _bottomCard({
    required String quote,
    required String name,
    required String studio,
    required bool highlight,
    required bool isMobile,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      constraints: const BoxConstraints(
        minHeight: 180,
      ),
      padding: EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: highlight ? const Color(0xFF2F3F00) : const Color(0xFFF3F4F3),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(height: 0.8.h,),

          /// 🔹 Quote Text
          CustomText(
            quote,
            fontSize: isMobile ? 10 : 13.3,
            fontWeight: FontWeight.w200,
            color: highlight ? AppColors.white : AppColors.black,
            textAlign: TextAlign.start,
          ),

          SizedBox(height: 14.h),

          /// 🔹 User Row
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage:
                const AssetImage("assets/images/baba.png"),
              ),

              const SizedBox(width: 10),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    name,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: highlight ? AppColors.option : AppColors.black,
                  ),
                  const SizedBox(height: 2),
                  CustomText(
                    studio,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w400,
                    color: highlight
                        ? Colors.white.withValues(alpha: 0.7)
                        : const Color(0xFF6A7282),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 2.h,)
        ],
      ),
    );
  }

  // ── ARROW BUTTON ─────────────────────────────────────────────
  Widget _arrowButton(IconData icon, VoidCallback onTap, bool isMobile) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        width: isMobile ? 10.w : 3.w,
        height: isMobile ? 10.w : 3.w,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 17, color: AppColors.white),
      ),
    );
  }
}