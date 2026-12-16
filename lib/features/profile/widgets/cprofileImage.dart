// import 'package:flutter/material.dart';
// import 'package:quizz_app/util/constans/colors.dart';

// class CprofileImage extends StatelessWidget {
//   const CprofileImage({
//     super.key,
//     this.onTap,
//     this.icon = Icons.border_color,
//   });

//   final VoidCallback? onTap;
//   final IconData icon;

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(7),
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: Colors.white,
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withValues(alpha: 0.12),
//                 blurRadius: 8,
//                 offset: const Offset(0, 3),
//               ),
//             ],
//           ),
//           child: const CircleAvatar(
//             radius: 61,
//             backgroundImage: AssetImage('assets/img/image_appBar.png'),
//             backgroundColor: Ccolors.primary,
//           ),
//         ),
//         Positioned(
//           bottom: 0,
//           right: 0,
//           child: GestureDetector(
//             behavior: HitTestBehavior.opaque,
//             onTap: onTap,
//             child: Container(
//               decoration: const BoxDecoration(
//                 color: Ccolors.white,
//                 shape: BoxShape.circle,
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(10),
//                 child: Icon(icon, size: 22, color: Ccolors.primary),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }