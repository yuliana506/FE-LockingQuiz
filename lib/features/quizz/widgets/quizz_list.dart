import 'package:flutter/material.dart';
import 'package:quizz_app/features/homescreens/widget/ccontainer_quiz.dart';
import 'package:quizz_app/util/constans/colors.dart';

class CquizzList extends StatelessWidget {
  const CquizzList({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        image: 'assets/img/matematika.jpg',
        titleQuizz: 'Kuis Matematika',
        author: 'Oleh: Margaret',
        minskor: 'minimal skor: 70',
        skorakhir: 'skor akhir : 50/100',
        status: 'remidi',
        colorStatus: Ccolors.error,
      ),
      (
        image: 'assets/img/bahasa_indo.jpg',
        titleQuizz: 'Kuis Bahasa indonesia',
        author: 'Oleh: Margaret',
        minskor: 'minimal skor: 70',
        skorakhir: 'skor akhir : 80/100',
        status: 'Lolos',
        colorStatus: Ccolors.succes,
      ),
      (
        image: 'assets/img/sejarah.png',
        titleQuizz: 'Kuis Sejarah',
        author: 'Oleh: Margaret',
        minskor: 'minimal skor: 70',
        skorakhir: 'skor akhir : 90/100',
        status: 'Lolos',
        colorStatus: Ccolors.succes,
      ),
      (
        image: 'assets/img/ekonomi.jpg',
        titleQuizz: 'Kuis Ekonomi',
        author: 'Oleh: Margaret',
        minskor: 'minimal skor: 70',
        skorakhir: 'skor akhir : 90/100',
        status: 'Lolos',
        colorStatus: Ccolors.succes,
      ),
    ];

    return Expanded(
      child: GridView.builder(
        padding: EdgeInsets.zero,
        scrollDirection: Axis.vertical,
        itemCount: items.length,
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          crossAxisSpacing: 200,
          mainAxisSpacing: 10,
          mainAxisExtent: 220,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          return CcontainerQuiz(
            gambarUrl: item.image,
            titleQuizz: item.titleQuizz,
            author: item.author,
            minskor: item.minskor,
            skorakhir: item.skorakhir,
            status: item.status,
            colorStatus: item.colorStatus,
          );
        },
      ),
    );
  }
}
