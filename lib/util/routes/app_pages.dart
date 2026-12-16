import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/presentation/bindings/quiz_binding.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/all_question.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/quiz_page.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/result_page.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/review_page.dart';
import 'package:quizz_app/util/routes/app_routes.dart';

class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: Routes.start,
      page: () => const QuizPage(),
      binding: QuizBinding(),
    ),
    GetPage(
      name: Routes.quiz,
      page: () => const QuizPage(),
      binding: QuizBinding(),
    ),
    // Memakai QuizController yang sama karena halaman kuis masih ada di stack.
    GetPage(name: Routes.allQuestions, page: () => const AllQuestion()),
    GetPage(name: Routes.result, page: () => const ResultPage()),
    GetPage(name: Routes.review, page: () => const ReviewPage()),
  ];
}
