import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';

/// Dikirim lewat Get.arguments saat membuka halaman pembahasan.
class ArgumenPembahasan {
  const ArgumenPembahasan({required this.percobaanId, required this.kuis});

  final int percobaanId;
  final Kuis kuis;
}