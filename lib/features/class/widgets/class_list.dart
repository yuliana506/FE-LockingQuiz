import 'package:flutter/material.dart';
import 'package:quizz_app/features/homescreens/widget/container_matkul.dart';

class CclassList extends StatelessWidget {
  const CclassList({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        titleMapel: 'Bahasa Indonesia',
        kelas: 'X MIPA 1',
        banyakKuis: '10 kuis tersedia',
        image: 'assets/img/bahasa_indo.jpg',
      ),
      (
        titleMapel: 'Ekonomi',
        kelas: 'X MIPA 1',
        banyakKuis: '12 kuis tersedia',
        image: 'assets/img/ekonomi.jpg',
      ),
      (
        titleMapel: 'Matematika',
        kelas: 'X MIPA 1',
        banyakKuis: '11 kuis tersedia',
        image: 'assets/img/matematika.jpg',
      ),
      (
        titleMapel: 'Sejarah',
        kelas: 'X MIPA 1',
        banyakKuis: '11 kuis tersedia',
        image: 'assets/img/sejarah.png',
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
          crossAxisSpacing: 260,
          mainAxisSpacing: 10,
          mainAxisExtent: 100,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          return CcontainerMatkul(
            titleMapel: item.titleMapel,
            kelas: item.kelas,
            banyakKuis: item.banyakKuis,
            gambarUrl: item.image,
            onTap: () {},
          );
        },
      ),
    );
  }
}
