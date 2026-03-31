import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trainr/core/web/website/controllers/landing_controller.dart';
import 'package:trainr/core/web/website/widgets/navbar_widget.dart';
import 'package:trainr/core/web/website/sections/hero_section.dart';
import 'package:trainr/core/web/website/sections/features_section.dart';
import 'package:trainr/core/web/website/sections/how_it_works_section.dart';
import 'package:trainr/core/web/website/sections/inquiry_section.dart';
import 'package:trainr/core/web/website/sections/testimonials_section.dart';
import 'package:trainr/core/web/website/sections/download_section.dart';
import 'package:trainr/core/web/website/sections/pricing_section.dart';
import 'package:trainr/core/web/website/sections/footer_section.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LandingController());
    final controller = Get.find<LandingController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        controller: controller.scrollController,
        child: Column(
          children: [
            const NavbarWidget(),
            const HeroSection(),
            const FeaturesSection(),
            HowItWorksSection(key: controller.howItWorksKey),
            InquirySection(key: controller.contactKey),
            const TestimonialsSection(),
            DownloadSection(key: controller.evolveOnTheGoKey),
            const PricingSection(),
            const FooterSection(),
          ],
        ),
      ),
    );
  }
}
