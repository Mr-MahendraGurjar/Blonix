import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/send/success_screen.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../../../../generated/assets.dart';
import '../../../../i18n/strings.g.dart';
import '../../../widgets/custom_appbar.dart';

class WithdrawScreen extends StatefulWidget {
  final String network;
  const WithdrawScreen({super.key, required this.network});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  final TextEditingController amountController = TextEditingController(
    text: '0',
  );
  String selectedNetwork = 'BNB Smart Chain (BEP20)';

  final List<Map<String, dynamic>> networks = [
    {"name": "BNB Smart Chain (BEP20)"},
    {"name": "Tron (TRC20)"},
    {"name": "Ethereum (ERC20)"},
  ];

  void _showNetworkPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: kAppBGColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MyText(
                text: t.earn.withdraw.select_network,
                size: 18,
                weight: FontWeight.w600,
                color: Colors.white,
              ),
              SizedBox(height: 20),
              ...networks.map((network) {
                final isSelected = network['name'] == selectedNetwork;
                return GestureDetector(
                  onTap: () {
                    setState(() => selectedNetwork = network['name']);
                    Navigator.pop(context);
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 10),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? kAppSecondaryColor.withValues(alpha: 0.2)
                          : kAppGreyColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyText(
                                text: network['name'],
                                size: 16,
                                weight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                        if (isSelected)
                          CommonImageView(svgPath: Assets.iconsSuccessIconNew),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        title: t.earn.withdraw.title,
        context: context,
        actions: [
          IconButton(
            onPressed: () {},
            icon: CommonImageView(svgPath: Assets.iconsRefresh),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Amount Input
              MyText(
                text: t.earn.withdraw.enter_amount,
                size: 18,
                weight: FontWeight.w500,
                color: Colors.white,
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyText(
                    text: "\$ ",
                    size: 48,
                    weight: FontWeight.bold,
                    color: kAppTextColor,
                    fontFamily: "SFPRODISPLAY",
                  ),
                  Flexible(
                    child: IntrinsicWidth(
                      child: TextField(
                        controller: amountController,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: kAppTextColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          isDense: true,
                        ),
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 40),

              // Network Selector
              MyText(
                text: t.earn.withdraw.select_network,
                size: 16,
                weight: FontWeight.w500,
                color: Colors.white,
              ),
              SizedBox(height: 10),
              GestureDetector(
                onTap: _showNetworkPicker,
                child: Stack(
                  children: [
                    Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    LiquidGlassLayer(
                      settings: const LiquidGlassSettings(
                        thickness: 20,
                        blur: 10,
                        visibility: 2,
                        saturation: 1,
                        glassColor: Colors.transparent,
                      ),
                      child: LiquidGlass(
                        shape: LiquidRoundedSuperellipse(borderRadius: 25),
                        child: Container(
                          height: 50,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xff2C2C2E,
                            ).withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Row(
                            children: [
                              MyText(
                                text: selectedNetwork,
                                size: 16,
                                weight: FontWeight.w500,
                                color: Colors.white,
                                fontFamily: "SFPRODISPLAY",
                              ),
                              const Spacer(),
                              Icon(
                                Icons.keyboard_arrow_down,
                                color: Colors.white.withValues(alpha: 0.7),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),

              // Withdraw Button
              MyButton.filled(
                buttonText: t.earn.withdraw.title,
                backgroundColor: kWhiteColor,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SuccessScreen(
                        title: t.earn.withdraw.success_title,
                        subtitle: t.earn.withdraw.success_subtitle,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
