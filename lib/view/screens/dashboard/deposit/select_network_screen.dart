import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/screens/dashboard/deposit/deposit_history_screen.dart';
import 'package:blonix/view/screens/dashboard/deposit/widgets/select_network_widget.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';

class SelectNetworkScreen extends StatefulWidget {
  final bool isDepositSelected;
  const SelectNetworkScreen({super.key, required this.isDepositSelected});

  @override
  State<SelectNetworkScreen> createState() => _SelectNetworkScreenState();
}

class _SelectNetworkScreenState extends State<SelectNetworkScreen> {
  int selectedIndex = 0; // Default first item selected

  final List<Map<String, dynamic>> networks = [
    {"name": "BNB Smart Chain (BEP20)", "fee": "1.00 USDT", "arrival": "3m"},
    // {"name": "Tron (TRC20)", "fee": "1.00 USDT", "arrival": "2m"},
    // {"name": "Ethereum (ERC20)", "fee": "2.50 USDT", "arrival": "5m"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kAppBGColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
        ),
        title: MyText(
          text: context.t.deposit.select_network,
          size: 15,
          weight: FontWeight.w500,
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DepositHistoryScreen(),
                ),
              );
            },
            icon: CommonImageView(svgPath: Assets.iconsRefresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: networks.length,
                itemBuilder: (context, index) {
                  return SelectNetworkWidget(
                    name: networks[index]["name"],
                    fee: networks[index]["fee"],
                    arrival: networks[index]["arrival"],
                    isSelected: selectedIndex == index,
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    isDepositSelected: widget.isDepositSelected,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
