import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/onboarding/controller/onboardingcontroller/onboarding_controller.dart';
import 'package:quizz_app/util/constans/colors.dart';

class OnboardingProgressBar extends StatelessWidget {
  const OnboardingProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = Get.find<OnboardingController>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: ()=> controller.previousPage(), 
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 24,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            ),
            const SizedBox(width: 16,),


            Expanded(child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Obx(() { 
                final double progress = controller.mulailangkah.value / (controller.totalLangkah - 1);
                
                return LinearProgressIndicator(
                value: progress,
                backgroundColor: Ccolors.darkprimary,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Colors.redAccent
                ),
                minHeight: 12,
              );}
              ),
            )),
            const SizedBox(width: 16,),

            Obx((){
              final int percent = ((controller.mulailangkah.value / (controller.totalLangkah - 1)) * 100).toInt();
              return Text(
                '$percent%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),
              );}
            )
        ],
      ),
    );
  }
}