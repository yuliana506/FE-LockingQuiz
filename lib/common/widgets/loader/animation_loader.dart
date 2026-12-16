import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/sizes.dart';

class CanimationLoaderWidget extends StatelessWidget {
  const CanimationLoaderWidget({
    super.key,
    required this.text,
    required this.animation,
    required this.showAction,
   this.actionText,
    this.onActionPressed,
  });

  final String text;
  final String animation;
  final bool showAction;
  final String? actionText;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
         LottieBuilder.asset(animation, width: MediaQuery.of(context).size.width * 0.8,),
         const SizedBox(height: Csizes.defaultSpace,),
         
         showAction?
         SizedBox(
          width: 250,
          child: OutlinedButton(onPressed: onActionPressed, 
          child: Text(
            actionText!,
            style:Theme.of(context).textTheme.bodyMedium!.apply(color: Ccolors.light),
          )
          ),
         )
         : const SizedBox()
        ],
      ),
    );
  }
}