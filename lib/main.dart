import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/core/mobile/common/controller/chat_controller.dart';
import 'package:trainr/core/mobile/common/controller/discover_controller.dart';
import 'package:trainr/core/web/website/landing_page.dart';
import 'package:trainr/services/storage_service.dart';
import 'package:trainr/core/mobile/common/pages/splash.dart';
import 'package:trainr/core/mobile/studio/pages/bottomBar/studio_bottom_bar.dart';
import 'package:trainr/core/mobile/trainer/pages/bottomBar/bottom_bar.dart';
import 'package:trainr/core/mobile/common/pages/chat/conversation.dart';
import 'package:trainr/core/mobile/trainer/pages/bottomBar/jobs/my_applications.dart';
import 'package:trainr/core/mobile/trainer/pages/bottomBar/settings/change_password.dart';
import 'package:trainr/core/mobile/common/pages/helpCenter/contract_us.dart';
import 'package:trainr/core/mobile/common/pages/helpCenter/help_center.dart';
import 'package:trainr/core/mobile/trainer/pages/bottomBar/settings/privacy_policy.dart';
import 'package:trainr/core/mobile/trainer/pages/bottomBar/settings/term_services.dart';
import 'package:trainr/core/mobile/common/pages/login.dart';
import 'package:trainr/core/mobile/trainer/pages/bottomBar/settings/profile.dart';
import 'package:trainr/core/mobile/common/pages/verify_email.dart';
import 'package:trainr/core/mobile/trainer/pages/studio_public_profile.dart';
import 'package:trainr/core/mobile/studio/pages/applicants/applicants_page.dart';
import 'package:trainr/core/mobile/studio/pages/applicants/trainer_profile_view.dart';
import 'package:trainr/config/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync(() => StorageService().init());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    bool isAdmin = true;
    return ResponsiveSizer(
      builder: (context, orientation, screenType) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          onInit: () {
            Get.put(StorageService());
            Get.put(DiscoverController());
            Get.put(ChatController());
          },
          defaultTransition: Transition.native,
          title: "Trainr",
          builder: EasyLoading.init(),
          transitionDuration: const Duration(milliseconds: 250),
          home: GetPlatform.isWeb
              ? (isAdmin ? LandingPage() : LandingPage())
              : Splash(),
          getPages: [
            GetPage(name: '/splash', page: () => Splash()),
            GetPage(name: '/bottom_bar', page: () => const BottomBar()),
            GetPage(
              name: '/studio_bottom_bar',
              page: () => const StudioBottomBar(),
            ),
            GetPage(
              name: '/my_applications',
              page: () => const MyApplicationsPage(),
            ),
            GetPage(
              name: '/conversation',
              page: () => const ConversationPage(),
            ),
            GetPage(
              name: '/studio_profile',
              page: () => const StudioPublicProfilePage(),
            ),
            GetPage(
              name: '/change_password',
              page: () => const ChangePasswordPage(),
            ),
            GetPage(name: '/privacy_policy', page: () => PrivacyPolicyPage()),
            GetPage(name: '/terms_of_service', page: () => TermServicesPage()),
            GetPage(name: '/help_center', page: () => const HelpCenterPage()),
            GetPage(name: '/contact_us', page: () => const ContractUsPage()),
            GetPage(name: '/login', page: () => const LoginPage()),
            GetPage(name: '/verify_email', page: () => const VerifyEmailPage()),
            GetPage(name: '/profile', page: () => const ProfilePage()),
            GetPage(
              name: '/studio_applicants',
              page: () => const ApplicantsPage(),
            ),
            GetPage(
              name: '/studio_trainer_profile',
              page: () => const TrainerProfileView(),
            ),
          ],
        );
      },
    );
  }
}
