import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';
import 'package:trainr/config/theme.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 100.w,
          height: 11.h,
          padding: EdgeInsets.symmetric(horizontal: 6.w,),
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo + Tagline
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 1.w,
                children: [
                  CustomText(
                    "trainr",
                    fontSize: 23,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primary,
                  ),
                  Container(
                    height: 15,
                    width: 1.8,
                    color: Colors.grey.shade200,
                  ),
                  CustomText(
                    "PERFECT FIT. FAST.",
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey,
                  ),
                ],
              ),

              // Nav Links + Button
              Row(
                spacing: 3.w,
                children: [
                  _navLink("The Process"),
                  _navLink("Why Us"),
                  _navLink("Pricing"),
                  _navLink("Contact Us"),
                ],
              ),

              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    height: 5.5.h,
                    width: 12.w,
                    padding: EdgeInsets.symmetric(horizontal: 4,vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.black,
                    ),
                    child: Center(
                      child: CustomText("Download App",
                        color: AppColors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.h,),
      ],
    );
  }

  Widget _navLink(String text) {
    return InkWell(
      onTap: () {},
      child: CustomText(
        text,
        fontSize: 13.5,
        fontWeight: FontWeight.w800,
        color: AppColors.black,
      ),
    );
  }
}