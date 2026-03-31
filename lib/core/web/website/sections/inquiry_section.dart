import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/config/theme.dart';
import 'package:trainr/config/global.dart';
import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';
import 'package:get/get.dart';
import 'package:trainr/core/web/website/controllers/landing_controller.dart';

class InquirySection extends StatelessWidget {
  const InquirySection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LandingController>();

    return Container(
      width: 100.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/background_section.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        width: 100.w,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // ── LEFT SIDE ─────────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 7.h),
                  Row(
                    children: [
                      _underlinedGreenText("Ready"),
                      CustomText(
                        " to",
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _underlinedGreenText("build"),
                      CustomText(
                        " your",
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  CustomText(
                    "dream team?",
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                  SizedBox(height: 4.h),
                  _featureItem(WebStrings.inquiryFeature1),
                  SizedBox(height: 1.5.h),
                  _featureItem(WebStrings.inquiryFeature2),
                  SizedBox(height: 1.5.h),
                  _featureItem(WebStrings.inquiryFeature3),
                  SizedBox(height: 7.h),
                ],
              ),
            ),

            SizedBox(width: 4.w),

            // ── RIGHT SIDE FORM CARD ───────────────────────────────
            Container(
              width: 28.w,
              padding: EdgeInsets.all(2.w),
              decoration:BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 30,
                    spreadRadius: 0,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Studio Name + Contact Name
                  Row(
                    children: [
                      Expanded(
                        child: _buildField(
                          controller: controller.studioNameController,
                          label: "Studio Name",
                          hint: "e.g. Iron Gym",
                          isMessageField: false,
                        ),
                      ),
                      SizedBox(width: 1.5.w),
                      Expanded(
                        child: _buildField(
                          controller: controller.nameController,
                          label: "Contact Name",
                          hint: "John Doe",
                          isMessageField: false,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 1.5.h),

                  _buildField(
                    controller: controller.emailController,
                    label: "Email Address",
                    hint: "john@studio.com",
                    keyboardType: TextInputType.emailAddress,
                    isMessageField: false,
                  ),

                  SizedBox(height: 1.5.h),

                  _buildField(
                    controller: controller.messageController,
                    label: "Message",
                    hint: "Tell us about your hiring needs...",
                    maxLines: 3,
                    isMessageField: true,
                  ),

                  SizedBox(height: 2.h),

                  // Send Inquiry button — full width pill
                  SizedBox(
                    width: double.infinity,
                    height: 6.5.h,
                    child: ElevatedButton(
                      onPressed: controller.sendInquiry,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.option,
                        foregroundColor: AppColors.primary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: CustomText(
                        "Send Inquiry",
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── INLINE FIELD BUILDER ─────────────────────────────────────
  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    required bool isMessageField,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 0),
          child: CustomText(
            label,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 0.9.h),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: TextStyle(
            fontSize: 13,
            color: AppColors.black,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              fontSize: 13,
              color: Color(0xFF6B7280),
            ),
            filled: true,
            fillColor: const Color(0xFFF2F4F2),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 1.6.w,
              vertical: isMessageField ? 2.2.h : 0.2.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(isMessageField ? 20 : 30),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(isMessageField ? 20 : 30),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(isMessageField ? 20 : 30),
              borderSide: BorderSide(
                color: AppColors.primary.withValues(alpha: 0.4),
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _underlinedGreenText(String text) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.option, width: 3),
        ),
      ),
      child: CustomText(
        text,
        fontSize: 44,
        fontWeight: FontWeight.w900,
        color: AppColors.option,
      ),
    );
  }

  Widget _featureItem(String text) {
    return Row(
      children: [
        Container(
          width: 2.w,
          height: 2.w,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.check, color: AppColors.option, size: 2.2.h),
        ),
        SizedBox(width: 1.2.w),
        CustomText(
          text,
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
      ],
    );
  }
}