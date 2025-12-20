import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/screens/dashboard/deposit/widgets/select_network_widget.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';

class SelectNetworkScreen extends StatelessWidget {
  const SelectNetworkScreen({super.key});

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
          text: "Select Network",
          size: 15,
          weight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: const [
                  SelectNetworkWidget(
                    name: "BNB Smart Chain (BEP20)",
                    isSelected: true,
                  ),
                  SelectNetworkWidget(name: "Tron (TRC20)", isSelected: false),
                  SelectNetworkWidget(
                    name: "Ethereum (ERC20)",
                    isSelected: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
