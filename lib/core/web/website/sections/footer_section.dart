import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/config/theme.dart';
import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';
import 'package:get/get.dart';
import 'package:trainr/core/web/website/controllers/landing_controller.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;
    final controller = Get.find<LandingController>();

    return Column(
      children: [
        // ── TOP CTA SECTION ─────────────────────────────────────
        Container(
          width: 100.w,
          color: AppColors.primary,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 5.w : 10.w,
            vertical: isMobile ? 5.h : 7.h,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 2.h,),

              CustomText(
                "TORONTO'S FITNESS HIRING\nPLATFORM IS HERE.",
                fontSize: isMobile ? 28 : 42,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 3.h),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 20,
                      spreadRadius: 2,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: SizedBox(
                  height: 6.h,
                  width: 15.w,
                  child: ElevatedButton(
                    onPressed: controller.scrollToEvolveSection,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 2.w),
                    ),
                    child: CustomText(
                      "Get Started for Free",
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 2.h,),
            ],
          ),
        ),

        // ── BOTTOM FOOTER ────────────────────────────────────────
        Container(
          width: 100.w,
          color: const Color(0xFF1E2820),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 5.w : 8.w,
            vertical: isMobile ? 4.h : 5.h,
          ),
          child: Column(
            children: [
              // Main footer content
              isMobile
                  ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _brandColumn(isMobile),
                  SizedBox(height: 4.h),
                  _linkColumn("PLATFORM", [
                    "Browse Trainers",
                    "Post Studio Job",
                    "Trainer Profiles",
                    "Matching Algorithm",
                  ]),
                  SizedBox(height: 3.h),
                  _linkColumn("RESOURCES", [
                    "Hiring Guides",
                    "Studio Success Stories",
                    "Certification Partners",
                    "Pricing Plans",
                  ]),
                  SizedBox(height: 3.h),
                  _linkColumn("LEGAL", [
                    "Terms of Use",
                    "Privacy Hub",
                    "Hiring Standards",
                    "Support Desk",
                  ]),
                ],
              )
                  : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: _brandColumn(isMobile)),
                  Expanded(
                    flex: 2,
                    child: _linkColumn("PLATFORM", [
                      "Browse Trainers",
                      "Post Studio Job",
                      "Trainer Profiles",
                      "Matching Algorithm",
                    ]),
                  ),
                  Expanded(
                    flex: 2,
                    child: _linkColumn("RESOURCES", [
                      "Hiring Guides",
                      "Studio Success Stories",
                      "Certification Partners",
                      "Pricing Plans",
                    ]),
                  ),
                  Expanded(
                    flex: 2,
                    child: _linkColumn("LEGAL", [
                      "Terms of Use",
                      "Privacy Hub",
                      "Hiring Standards",
                      "Support Desk",
                    ]),
                  ),
                ],
              ),

              SizedBox(height: 4.h),

              // Bottom bar — copyright + socials
              isMobile
                  ? Column(
                children: [
                  const Divider(color: Colors.white12),
                  SizedBox(height: 2.h),
                  CustomText(
                    "© 2024 TRAINR TALENT INC. ALL RIGHTS RESERVED.",
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Colors.white38,
                  ),
                  SizedBox(height: 1.5.h),
                  _socialLinks(),
                ],
              )
                  : Column(
                children: [
                  const Divider(color: Colors.white12),
                  SizedBox(height: 2.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        "© 2024 TRAINR TALENT INC. ALL RIGHTS RESERVED.",
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: Colors.white38,
                      ),
                      _socialLinks(),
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

  // ── BRAND COLUMN ─────────────────────────────────────────────
  Widget _brandColumn(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          "trainr",
          fontSize: 22,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),

        SizedBox(height: 1.5.h),

        SizedBox(
          width: isMobile ? 80.w : 18.w,
          child: CustomText(
            "Building the strongest fitness communities in the GTA through intelligent talent matching. Built by owners, for owners.",
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.white54,
          ),
        ),

        SizedBox(height: 2.h),

        // "PROUDLY TORONTO-OWNED" + maple leaf
        Row(
          children: [
            CustomText(
              "PROUDLY TORONTO-OWNED",
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            SizedBox(width: 0.5.w),
            const Text("🍁", style: TextStyle(fontSize: 12)),
          ],
        ),
      ],
    );
  }

  // ── LINK COLUMN ──────────────────────────────────────────────
  Widget _linkColumn(String heading, List<String> links) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          heading,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
        SizedBox(height: 1.5.h),
        ...links.map(
              (link) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: () {},
              child: CustomText(
                link,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.white54,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── SOCIAL LINKS ─────────────────────────────────────────────
  Widget _socialLinks() {
    return Row(
      children: [
        Icon(Icons.camera_alt_outlined, color: Colors.white54, size: 14),
        SizedBox(width: 0.5.w),
        CustomText(
          "INSTAGRAM",
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: Colors.white54,
        ),
        SizedBox(width: 2.w),
        Icon(Icons.link, color: Colors.white54, size: 14),
        SizedBox(width: 0.5.w),
        CustomText(
          "LINKEDIN",
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: Colors.white54,
        ),
      ],
    );
  }
}