import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trainr/config/global.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:trainr/services/firebase/web_inquiry_service.dart';

class LandingController extends GetxController {
  final ScrollController scrollController = ScrollController();

  final GlobalKey evolveOnTheGoKey = GlobalKey();
  final GlobalKey howItWorksKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey(); // Inquiry form section

  final nameController = TextEditingController();
  final lastNameController = TextEditingController();
  final studioNameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();

  @override
  void onClose() {
    scrollController.dispose();
    nameController.dispose();
    lastNameController.dispose();
    studioNameController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.onClose();
  }

  void scrollToSection(GlobalKey key) {
    if (key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  void scrollToEvolveSection() {
    scrollToSection(evolveOnTheGoKey);
  }

  Future<void> sendInquiry() async {
    if (emailController.text.isEmpty ||
        messageController.text.isEmpty ||
        nameController.text.isEmpty) {
      EasyLoading.showError("Please fill required fields");
      return;
    }

    EasyLoading.show(status: 'Sending inquiry...');
    try {
      // TODO: Call WebInquiryService.sendInquiry to sohaibaslam127@gmail.com
      // For now, logging to console as requested "just nutshell"
      logger.i(
        "Sending inquiry from ${nameController.text} (${emailController.text})",
      );
      logger.i(
        "Studio: ${studioNameController.text}, Message: ${messageController.text}",
      );

      await Future.delayed(const Duration(seconds: 1)); // simulate network call

      EasyLoading.showSuccess("Inquiry sent successfully!");

      // Clear fields
      nameController.clear();
      lastNameController.clear();
      studioNameController.clear();
      emailController.clear();
      messageController.clear();
    } catch (e) {
      logger.e("Failed to send inquiry: $e");
      EasyLoading.showError("Failed to send inquiry. Please try again later.");
    }
  }
}
