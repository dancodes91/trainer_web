// <<<<<<< HEAD
// // import 'package:flutter/material.dart';
// // import 'package:responsive_sizer/responsive_sizer.dart';
// // import 'package:trainr/config/theme.dart';
// //
// // class StatsSection extends StatelessWidget {
// //   const StatsSection({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: 100.w,
// //       color: AppColors.background,
// //     );
// //   }
// // }
// =======
// import 'package:flutter/material.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';
// import 'package:trainr/config/global.dart';
// import 'package:trainr/config/theme.dart';
// import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';
//
// class StatsSection extends StatelessWidget {
//   const StatsSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     bool isMobile = MediaQuery.of(context).size.width < 800;
//
//     return Container(
//       width: 100.w,
//       color: AppColors.background,
//       padding: EdgeInsets.symmetric(
//         horizontal: isMobile ? 5.w : 10.w,
//         vertical: isMobile ? 3.h : 5.h,
//       ),
//       child: isMobile
//           ? Column(
//               children: [
//                 _statItem(
//                   WebStrings.stats1Title,
//                   WebStrings.stats1Sub,
//                   isMobile,
//                 ),
//                 SizedBox(height: 3.h),
//                 _statItem(
//                   WebStrings.stats2Title,
//                   WebStrings.stats2Sub,
//                   isMobile,
//                 ),
//                 SizedBox(height: 3.h),
//                 _statItem(
//                   WebStrings.stats3Title,
//                   WebStrings.stats3Sub,
//                   isMobile,
//                 ),
//                 SizedBox(height: 3.h),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Icon(
//                       Icons.local_fire_department,
//                       color: Colors.orange,
//                       size: 30,
//                     ),
//                     SizedBox(width: 2.w),
//                     _statItem(
//                       WebStrings.stats4Title,
//                       WebStrings.stats4Sub,
//                       isMobile,
//                     ),
//                   ],
//                 ),
//               ],
//             )
//           : Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _statItem(
//                   WebStrings.stats1Title,
//                   WebStrings.stats1Sub,
//                   isMobile,
//                 ),
//                 const SizedBox(
//                   height: 50,
//                   child: VerticalDivider(color: Colors.grey, thickness: 1),
//                 ),
//                 _statItem(
//                   WebStrings.stats2Title,
//                   WebStrings.stats2Sub,
//                   isMobile,
//                 ),
//                 const SizedBox(
//                   height: 50,
//                   child: VerticalDivider(color: Colors.grey, thickness: 1),
//                 ),
//                 _statItem(
//                   WebStrings.stats3Title,
//                   WebStrings.stats3Sub,
//                   isMobile,
//                 ),
//                 const SizedBox(
//                   height: 50,
//                   child: VerticalDivider(color: Colors.grey, thickness: 1),
//                 ),
//                 Row(
//                   children: [
//                     const Icon(
//                       Icons.local_fire_department,
//                       color: Colors.orange,
//                       size: 30,
//                     ),
//                     SizedBox(width: 2.w),
//                     _statItem(
//                       WebStrings.stats4Title,
//                       WebStrings.stats4Sub,
//                       isMobile,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//     );
//   }
//
//   Widget _statItem(String title, String sub, bool isMobile) {
//     return Column(
//       crossAxisAlignment: isMobile
//           ? CrossAxisAlignment.center
//           : CrossAxisAlignment.start,
//       children: [
//         CustomText(
//           title,
//           fontSize: isMobile ? 28 : 32,
//           fontWeight: FontWeight.bold,
//           color: AppColors.primary,
//         ),
//         SizedBox(height: 1.h),
//         CustomText(sub, fontSize: isMobile ? 14 : 16, color: AppColors.black),
//       ],
//     );
//   }
// }
// >>>>>>> de89bf6ee05638ed1a10fc1d0bc9ed619c910df5
