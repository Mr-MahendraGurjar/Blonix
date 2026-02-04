import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/congratulations_screen.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/auth_provider.dart';

class ReferralScreen extends ConsumerStatefulWidget {
  const ReferralScreen({super.key});

  @override
  ConsumerState<ReferralScreen> createState() => _ReferralScreenState();
}

class _ReferralScreenState extends ConsumerState<ReferralScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _referralCodentroller = TextEditingController();

  @override
  void dispose() {
    _referralCodentroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 28),
                  Align(
                    alignment: Alignment.center,
                    child: CommonImageView(
                      height: 14,
                      imagePath: Assets.imagesAppName,
                    ),
                  ),
                  SizedBox(height: 25),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: CommonImageView(
                      svgPath: Assets.iconsLeftIcon,
                      height: 15,
                    ),
                  ),
                  SizedBox(height: 25),
                  MyText(
                    text: t.auth.sign_up.referal.do_you_have_a_referral_code,
                    size: 28,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w700,
                  ),
                  SizedBox(height: 10),
                  MyText(
                    text: t.auth.sign_up.referal.enter_your_referral_code,
                    size: 12,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    autovalidateMode: AutovalidateMode.onUnfocus,
                    controller: _referralCodentroller,
                    hint: t.auth.sign_up.referal.enter_referral_code,
                    label: t.auth.sign_up.referal.enter_referral_code,
                    keyboardType: TextInputType.text,
                    suffixIcon: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          authState.isRepeatObscure
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: kAppGreyColor,
                          size: 20,
                        ),
                      ],
                    ),
                    validator: (value) {
                      return null;
                    },
                  ),
                  SizedBox(height: 25),

                  // Continue Button
                  MyButton.filled(
                    buttonText: context.t.auth.sign_up.referal.continue_action,
                    onTap: () async {
                      if (context.mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CongratulationsScreen(),
                          ),
                        );
                      }
                    },
                    backgroundColor: kAppPrimaryColor,
                    textColor: Colors.black,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
