import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/config/theme.dart';
import 'package:trainr/config/global.dart';
import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';

class DownloadSection extends StatelessWidget {
  const DownloadSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    final leftSide = Center(
      child: Image.asset(
        'assets/images/shaded_mobile.png',
        fit: BoxFit.contain,
        height: isMobile ? 45.h : 120.h,
      ),
    );

    final rightSide = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 1.2.w, vertical: 0.6.h),
          decoration: BoxDecoration(
            color: AppColors.option,
            borderRadius: BorderRadius.circular(50),
          ),
          child: CustomText(
            "NEW MOBILE APP",
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.black,
          ),
        ),

        SizedBox(height: 2.h),

        CustomText(
          WebStrings.downloadTitle,
          fontSize: isMobile ? 32 : 44,
          fontWeight: FontWeight.w900,
          color: const Color(0xFF2F3F00),
          textAlign: TextAlign.left,
        ),

        SizedBox(height: 2.h),

        SizedBox(
          width: isMobile ? 85.w : 32.w,
          child: CustomText(
            WebStrings.downloadSub,
            fontSize: 14,
            fontWeight: FontWeight.w300,
            color: const Color(0xFF434842),
          ),
        ),

        SizedBox(height: 4.h),

        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _storeButton(
              icon: Icons.apple,
              topLabel: "DOWNLOAD ON THE",
              mainLabel: "App Store",
            ),
            SizedBox(width: 0.8.w),
            _storeButton(
              icon: Icons.play_arrow_rounded,
              topLabel: "GET IT ON",
              mainLabel: "Google Play",
            ),
          ],
        ),
      ],
    );

    return Container(
      width: 100.w,
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 5.w : 10.w,
        vertical: isMobile ? 5.h : 8.h,
      ),
      child: isMobile
          ? Column(
        children: [
          leftSide,
          SizedBox(height: 4.h),
          rightSide,
        ],
      )
          : Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 7,
            child: leftSide,
          ),
          Expanded(
            flex: 4,
            child: rightSide,
          ),
        ],
      ),
    );
  }

  Widget _storeButton({
    required IconData icon,
    required String topLabel,
    required String mainLabel,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          // Add your onTap logic here
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 1.2.h),
          decoration: BoxDecoration(
            color: const Color(0xFF2F3F00),
            borderRadius: BorderRadius.circular(50),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 22),
              SizedBox(width: 0.8.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    topLabel,
                    style: const TextStyle(
                      fontSize: 9,
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                    ),
                  ),
                  Text(
                    mainLabel,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}