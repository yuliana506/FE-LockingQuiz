import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:quizz_app/features/quizz/controller/quizz_controller.dart';
import 'package:quizz_app/util/constans/colors.dart';

class ChipsCategory extends StatelessWidget {
  const ChipsCategory({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(QuizzController());
    return SizedBox(
      height: 57,
      child: Container(
        decoration: BoxDecoration(color: Ccolors.white),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: c.category.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) => Obx(() {
              final selected = c.selectedIndex.value == i;
              return GestureDetector(
                onTap: () => c.select(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? Ccolors.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: selected ? Ccolors.primary : Ccolors.darkGrey,
                    ),
                  ),
                  child: Text(
                    c.category[i],
                    style: TextStyle(
                      color: selected ? Ccolors.white : Ccolors.darkGrey,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
