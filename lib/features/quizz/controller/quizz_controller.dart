import 'package:get/get.dart';

class QuizzController extends GetxController {
  final category = ['Semua', 'UAS', 'UTS', 'Harian'];
  final selectedIndex = 0.obs;
  void select(int i) => selectedIndex.value = i;
}