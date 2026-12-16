import 'package:flutter/material.dart';
import 'package:quizz_app/util/auth/startup_router.dart';
import 'package:quizz_app/util/constans/colors.dart';

class StartupGate extends StatefulWidget {
  const StartupGate({super.key});

  @override
  State<StartupGate> createState() => _StartupGateState();
}

class _StartupGateState extends State<StartupGate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => StartupRouter.goNext());
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Ccolors.primary,
      body: Center(child: CircularProgressIndicator(color: Ccolors.white)),
    );
  }
}