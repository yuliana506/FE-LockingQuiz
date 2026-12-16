// import 'package:aplikasi_magang/util/constants/colors.dart';
// import 'package:aplikasi_magang/util/constants/image_strings.dart';
// import 'package:aplikasi_magang/util/constants/text_string.dart';
// import 'package:flutter/material.dart';
// import 'package:quizz_app/util/constans/image_strings.dart';
// import 'package:quizz_app/util/constans/text_strings.dart';

// class CsigngupSocialButton extends StatelessWidget {
//   const CsigngupSocialButton({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () {},
//             // ignore: sort_child_properties_last
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Image.asset(Cimage.facebook, height: 24, width: 24),
//                 const SizedBox(width: 16),
//                 Text(
//                   Ctext.facebook,
//                   style: Theme.of(context).textTheme.headlineSmall
//                       ?.copyWith(color: Ccolors.grey),
//                 ),
//               ],
//             ),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Ccolors.accent,
//               padding: EdgeInsets.all(16),
//               side: BorderSide.none,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(14),
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () {},
//             // ignore: sort_child_properties_last
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Image.asset(Cimage.googleLogo, height: 24, width: 24),
//                 const SizedBox(width: 16),
//                 Text(
//                   Ctext.google,
//                   style: Theme.of(context).textTheme.headlineSmall
//                       ?.copyWith(color: Ccolors.grey),
//                 ),
//               ],
//             ),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Ccolors.accent,
//               padding: EdgeInsets.all(16),
//               side: BorderSide.none,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(14),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }