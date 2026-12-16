
// import 'package:flutter/material.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_instance/src/extension_instance.dart';

// class CprofileImagePict extends StatelessWidget {
//   const CprofileImagePict({
//     super.key, required this.onPressed,
//   });

//   final VoidCallback onPressed; 

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<ProfileController>();
//     return Stack(
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(
//             right: 16.0,
//             top: 8.0,
//             bottom: 8.0,
//           ),
    
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               GestureDetector(
//                 onTap: onPressed,
//                 child: CircleAvatar(
//                   radius: 18,
//                          backgroundImage: controller.photoUrl.value != null
//                               ?  NetworkImage(controller.photoUrl.value!)
//                               :  AssetImage(Cimage.profileAppBar) as ImageProvider,
//                                                     onBackgroundImageError:
//                               controller.photoUrl.value != null
//                               ? (exception, stackTrace) {
//                                   debugPrint(
//                                     'Gagal memuat foto profile : $exception',
//                                   );
//                                 }
//                               : null,
//                 ),
//               ),
//               Positioned(
//                 left: 0,
//                 bottom: 0,
//                 child: Container(
//                   height: 10,
//                   width: 10,
//                   decoration: BoxDecoration(
//                     color: Ccolors.warning,
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }