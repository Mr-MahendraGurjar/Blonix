import 'dart:ui';

import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/screens/dashboard/send/send_blinox_user.dart';
import 'package:blonix/view/widgets/custom_select_type_widget.dart';
import 'package:flutter/material.dart';

class SendBottomSheet extends StatelessWidget {
  const SendBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Wrap(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                // height: MediaQuery.of(context).size.height * 0.4,
                decoration: BoxDecoration(
                  color: kAppBGColor.withValues(
                    alpha: 0.8,
                  ), // Semi-transparent for glass effect
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  border: Border(
                    top: BorderSide(
                      color: Colors.white.withValues(alpha: 0.5),
                      width: 1.5,
                    ),
                  ),
                ),
                padding: EdgeInsets.only(top: 8),
                child: Stack(
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 36,
                          height: 4,
                          decoration: BoxDecoration(
                            color: kAppGreyColor.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        SizedBox(height: 20),
                        CustomSelectTypeWidget(
                          svgPath: 'assets/icons/send_bs_icon.svg',
                          title: context.t.dashboard.send.send_to_blonix_user.title,
                          subtitle: context.t.dashboard.send.send_to_blonix_user.subtitle,
                          isComingSoon: false,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SentToBlonixUser(),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 30),
                        // CustomSelectTypeWidget(
                        //   svgPath: 'assets/icons/fiat_payout_bs_icon.svg',
                        //   title: context.t.dashboard.send.payout.title,
                        //   subtitle: context.t.dashboard.send.payout.subtitle,
                        //   isComingSoon: true,
                        //   onTap: () {},
                        // ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
