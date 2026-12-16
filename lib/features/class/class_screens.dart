import 'package:flutter/material.dart';
import 'package:quizz_app/features/class/widgets/class_list.dart';
import 'package:quizz_app/util/constans/colors.dart';

class ClassScreens extends StatelessWidget {
  const ClassScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 12,
                right: 12,
                left: 12,
                bottom: 16,
              ),
              child: TextFormField(
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Ccolors.primary),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  prefixIconColor: Ccolors.primary,
                  suffixIcon: const Icon(Icons.tune),
                  suffixIconColor: Ccolors.primary,
                  labelText: 'Ketikkan mata pelajaran',
                  labelStyle: TextStyle(color: Ccolors.primary),
                  floatingLabelStyle: TextStyle(color: Ccolors.primary),
                  filled: true,
                  fillColor: Ccolors.primary.withOpacity(0.2),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color: Ccolors.primary,
                      width: 2,
                      // strokeAlign: BorderSide.strokeAlignInside,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color: Ccolors.primary,
                      width: 2.0,
                    ),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color: Ccolors.primary,
                      width: 2.0,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: CclassList(),
          ),
        ],
      ),
    );
  }
}
