import 'package:flutter/material.dart';
import 'package:quizz_app/features/quizz/widgets/chips_category.dart';
import 'package:quizz_app/features/quizz/widgets/form_header.dart';
import 'package:quizz_app/features/quizz/widgets/quizz_list.dart';
import 'package:quizz_app/util/constans/colors.dart';

class QuizzScreens extends StatelessWidget {
  const QuizzScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Ccolors.primary,
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(12, 12, 12, 0),
              child: CfromHeader(),
            ),
            const SizedBox(height: 12),
            const ChipsCategory(),
            const SizedBox(height: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: const CquizzList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
