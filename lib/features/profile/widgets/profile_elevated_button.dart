
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:quizz_app/features/profile/controller/profile_controller.dart';
import 'package:quizz_app/util/constans/colors.dart';

class ProdileElevatedButton extends StatelessWidget {
  const ProdileElevatedButton({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
     final c = Get.find<ProfileController>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Obx(
        () => SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton(
            onPressed: c.isSaving.value ? null : c.simpan,
            style: ElevatedButton.styleFrom(
              backgroundColor: Ccolors.secondary,
              disabledBackgroundColor: Ccolors.secondary.withValues(alpha: 0.6),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: c.isSaving.value
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Colors.white,
                    ),
                  )
                : Text(
                    'Simpan',
                    style: Theme.of(context).textTheme.headlineSmall
                        ?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
          ),
        ),
      ),
    );
  }
}