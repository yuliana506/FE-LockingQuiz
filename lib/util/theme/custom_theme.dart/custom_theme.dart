import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/sizes.dart';
import 'package:quizz_app/util/helpers/fiture.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class CappBar extends StatelessWidget implements PreferredSizeWidget {
  const CappBar({
    super.key,
    this.title,
    // this.showBackArrow = true,
    // this.leadingIcon,
    this.actions,
    // this.leadingOnPressed,
  });

  final Widget? title;
  // final bool showBackArrow;
  // final IconData? leadingIcon;
  final List<Widget>? actions;
  // final VoidCallback? leadingOnPressed;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Padding(
      padding: const EdgeInsetsGeometry.symmetric(horizontal: Csizes.md),
      child: AppBar(
        // automaticallyImplyLeading: false,
        // leading: showBackArrow
        //     ? IconButton(
        //         onPressed: () {},
        //         icon: Icon(
        //           Icons.menu,
        //           color: dark ? Ccolors.white : Ccolors.darkGrey,
        //         ),
        //       )
        //     : leadingIcon != null
        //     ? IconButton(onPressed: leadingOnPressed, icon: Icon(leadingIcon))
        //     : null,
        iconTheme: IconThemeData(color: dark ? Ccolors.white : Ccolors.black),
        title: title,
        actions: actions,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(CdeviceUtil.getAppBarHeight());
}