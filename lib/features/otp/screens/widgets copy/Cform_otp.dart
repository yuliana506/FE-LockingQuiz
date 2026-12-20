import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/forgetpassword/controller/forget_controller.dart';
import 'package:quizz_app/features/register/validators/auth_validators.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class CformOtp extends StatefulWidget {
  const CformOtp({super.key});

  @override
  State<CformOtp> createState() => _CformOtpState();
}

class _CformOtpState extends State<CformOtp> {
  static const _jumlahDigit = 6;

  final controller = Get.find<LupaPasswordController>();
  final _fokus = FocusNode();

  @override
  void dispose() {
    _fokus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);

    return Form(
      key: controller.otpFormKey,
      child: FormField<String>(
        validator: (_) =>
            controller.serverError('otp') ??
            AuthValidators.kodeOtp(controller.otp.text),
        builder: (state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  // Tampilan: 6 kotak yang mengikuti isi input di bawahnya.
                  ListenableBuilder(
                    listenable: Listenable.merge([controller.otp, _fokus]),
                    builder: (_, __) {
                      final teks = controller.otp.text;
                      final posisiAktif = teks.length.clamp(
                        0,
                        _jumlahDigit - 1,
                      );

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(_jumlahDigit, (i) {
                          final aktif = _fokus.hasFocus && i == posisiAktif;
                          return Container(
                            height: 70,
                            width: 48,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Ccolors.accent,
                              borderRadius: BorderRadius.circular(14),
                              border: aktif
                                  ? Border.all(
                                      color: Ccolors.secondary,
                                      width: 4,
                                    )
                                  : Border.all(color: Colors.transparent),
                            ),
                            child: Text(
                              i < teks.length ? teks[i] : '',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          );
                        }),
                      );
                    },
                  ),

                  // Input sebenarnya: transparan, menutupi seluruh kotak.
                  Positioned.fill(
                    child: TextField(
                      controller: controller.otp,
                      focusNode: _fokus,
                      autofocus: true,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.oneTimeCode],
                      maxLength: _jumlahDigit,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      showCursor: false,
                      enableInteractiveSelection: false,
                      style: const TextStyle(color: Colors.transparent),
                      decoration: const InputDecoration(
                        counterText: '',
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                      ),
                      onChanged: (_) {
                        controller.clearServerError('otp');
                        if (state.hasError) state.reset();
                      },
                      onSubmitted: (_) => controller.verifikasiOtp(),
                    ),
                  ),
                ],
              ),
              if (state.hasError)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    state.errorText!,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Ccolors.error),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
