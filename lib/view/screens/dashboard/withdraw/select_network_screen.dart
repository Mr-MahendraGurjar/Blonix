// import 'package:blonix/constant/app_colors.dart';
// import 'package:blonix/view/widgets/my_text_widget.dart';
// import 'package:flutter/material.dart';

// import '../../../widgets/custom_appbar.dart';

// class SelectNetworkScreen extends StatefulWidget {
//   const SelectNetworkScreen({super.key});

//   @override
//   State<SelectNetworkScreen> createState() => _SelectNetworkScreenState();
// }

// class _SelectNetworkScreenState extends State<SelectNetworkScreen> {
//   int selectedIndex = 0; // Default BNB Smart Chain selected

//   final List<Map<String, dynamic>> networks = [
//     {
//       "shortName": "BNB Smart Chain",
//       "fullName": "BNB Smart Chain (BEP20)",
//       "fee": "1.00 USDT",
//       "arrival": "1m",
//       "icon": Icons.diamond,
//       "iconColor": Colors.amber,
//     },
//     {
//       "shortName": "Tron",
//       "fullName": "Tron (TRC20)",
//       "fee": "5.00 USDT",
//       "arrival": "1m",
//       "icon": Icons.currency_bitcoin,
//       "iconColor": Colors.red,
//     },
//     {
//       "shortName": "Ethereum",
//       "fullName": "Ethereum (ERC20)",
//       "fee": "1.00 USDT",
//       "arrival": "1m",
//       "icon": Icons.currency_bitcoin,
//       "iconColor": Colors.blue,
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: customAppbar(
//         title: 'Select Network',
//         context: context,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 20),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: networks.length,
//                 itemBuilder: (context, index) {
//                   final network = networks[index];
//                   final isSelected = selectedIndex == index;
//                   return GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         selectedIndex = index;
//                       });
//                       // Return selected network
//                       Navigator.pop(context, {
//                         'shortName': network['shortName'],
//                         'fullName': network['fullName'],
//                       });
//                     },
//                     child: Container(
//                       margin: const EdgeInsets.only(bottom: 12),
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: kLightBlockColor,
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(
//                           color: isSelected
//                               ? kAppGreenColor
//                               : kAppTextColor.withValues(alpha: 0.1),
//                           width: isSelected ? 2 : 1,
//                         ),
//                       ),
//                       child: Row(
//                         children: [
//                           Container(
//                             width: 40,
//                             height: 40,
//                             decoration: BoxDecoration(
//                               color: (network['iconColor'] as Color)
//                                   .withValues(alpha: 0.2),
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: Icon(
//                               network['icon'] as IconData,
//                               color: network['iconColor'] as Color,
//                               size: 24,
//                             ),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 MyText(
//                                   text: network['fullName'] as String,
//                                   size: 16,
//                                   weight: FontWeight.w600,
//                                   color: Colors.white,
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Row(
//                                   children: [
//                                     MyText(
//                                       text: 'Fee',
//                                       size: 12,
//                                       color: kAppTextColor.withValues(alpha: 0.5),
//                                     ),
//                                     const Spacer(),
//                                     MyText(
//                                       text: network['fee'] as String,
//                                       size: 12,
//                                       color: kAppTextColor,
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Row(
//                                   children: [
//                                     MyText(
//                                       text: 'Est. arrival',
//                                       size: 12,
//                                       color: kAppTextColor.withValues(alpha: 0.5),
//                                     ),
//                                     const Spacer(),
//                                     MyText(
//                                       text: network['arrival'] as String,
//                                       size: 12,
//                                       color: kAppTextColor,
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
