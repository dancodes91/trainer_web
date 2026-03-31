import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:remixicon/remixicon.dart';
import 'package:trainr/models/user_model.dart';

UserModel currentUser = UserModel();
Logger logger = Logger();

String fontFamily = "Inter";
String fontFamily2 = "Inter";

final List<String> referredByOptions = [
  'Social Media',
  'Friend/Colleague',
  'Studio',
  'Other',
];

final List<String> availableModalities = [
  'Strength',
  'HIIT',
  'Yoga',
  'Pilates',
  'Spin',
  'Boxing',
];

final List<String> yearsExpOptions = ['<1 yr', '1-3 yrs', '4-7 yrs', '8+ yrs'];

final List<String> classSizeOptions = [
  'Small (1-10)',
  'Medium (11-25)',
  'Large (25+)',
];

final List<String> travelRadiusOptions = ['<5km', '5-10km', '10km+'];

final List<String> transportOptions = ['Car', 'Public Transit', 'Bike', 'Walk'];

final List<String> workPrefOptions = [
  'Full Time',
  'Part Time',
  'Contract',
  'Substitute/Cover',
  'Other',
];

final List<String> availableEnvironments = [
  'Boutique Studio',
  'Big Box Gym',
  'Corporate Wellness',
  'Outdoor/Bootcamp',
];

final List<String> contactSubjects = [
  'Verification',
  'Billing',
  'Technical',
  'General',
];

List<IconData> notificationIcons = [
  Remix.shield_check_line,
  Remix.eye_line,
  Remix.chat_1_line,
  Remix.briefcase_line,
  Remix.settings_line,
];

class WebStrings {
  static const String heroTitle = "Find Your\nPerfect Fit.";
  static const String heroSubtitle =
      "Stop wasting hours finding the right fitness professionals. We connect premium studios with Toronto's top certified trainers.";
  static const String heroBadge = "CANADA'S FITNESS HIRING PLATFORM — TORONTO, ON";

  static const String stats1Title = "500+";
  static const String stats1Sub = "Certified Verified";
  static const String stats2Title = "100%";
  static const String stats2Sub = "Certified Verified";
  static const String stats3Title = "48 hrs";
  static const String stats3Sub = "Avg. Hiring Time";
  static const String stats4Title = "Toronto";
  static const String stats4Sub = "Launch Partners";
  static const String featuresTitle =
      "Stop Generic Hiring.\nStart Precise Matching.";
  static const String featuresSub =
      "Find the right professionals FAST. Ensure precise matching and maintain your standard of service without uncertified hires.";
  static const String howItWorksTitle = "How it works?";
  static const String howItWorksSub =
      "Your streamlined process to hire professionals quickly and easily.";
  static const String inquiryTitle = "Ready to build your dream team?";
  static const String inquiryFeature1 =
      "Access pre-certified fitness professionals";
  static const String inquiryFeature2 =
      "Streamlined interview & hiring process";
  static const String inquiryFeature3 =
      "Match based on your studio's specific needs";
  static const String testimonialsTitle =
      "Trusted by Toronto's\nTop Fitness Hubs.";
  static const String downloadTitle = "Evolve On The Go";
  static const String downloadSub =
      "The trainr experience, refined for mobile. Post shifts, review"
  "applicants, and chat with talent anywhere in the city. Real-time"
  "hiring at your fingertips.";


  static const String pricingTitle = "Simple Pricing.\nNo Strings Attached.";
  static const String pricingSub = "Find the plan that fits your studio needs.";
  static const String footerTagline =
      "TORONTO'S FITNESS HIRING\nPLATFORM IS HERE.";
}
