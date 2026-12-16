
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:quizz_app/util/constans/colors.dart';

class ListForm extends StatelessWidget {
  const ListForm({
    super.key, required this.title, required this.nama,
  });

  final String title, nama;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge
            ?.copyWith(
              color: Ccolors.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
      subtitle: Text(
        nama,
        style: Theme.of(context).textTheme.bodySmall
            ?.copyWith(
              color: Ccolors.darkGrey,
              fontWeight: FontWeight.normal,
            ),
      ),
    );
  }
}
