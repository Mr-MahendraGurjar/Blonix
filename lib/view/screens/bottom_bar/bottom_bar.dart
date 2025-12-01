import 'dart:io';
import 'package:blonix/view/screens/hub/hub.dart';
import 'package:flutter/material.dart';
import 'package:flutter_floating_bottom_bar/flutter_floating_bottom_bar.dart';

import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/screens/benefits/benefits.dart';
import 'package:blonix/view/screens/dashboard/dashboard.dart';

import 'package:blonix/view/screens/dashboard/apply_card/apply_card.dart';
import 'package:blonix/view/widgets/common_image.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key, this.currentIndex = 0});
  final int? currentIndex;

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar>
    with SingleTickerProviderStateMixin {
  late List<Map<String, dynamic>> items;
  late int _currentIndex;

  final List<Widget> screens = [Dashboard(), ChooseCard(), Benefits(), Hub()];

  late AnimationController _blinkController;
  late Animation<double> _blinkAnimation;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.currentIndex ?? 0;
    updateItems();

    _blinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _blinkAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _blinkController, curve: Curves.easeInOut),
    );

    _blinkController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _blinkController.reverse();
      }
    });
  }

  @override
  void dispose() {
    _blinkController.dispose();
    super.dispose();
  }

  void updateItems() {
    items = [
      {
        'image': _currentIndex == 0 ? Assets.bottomDashFill : Assets.bottomDash,
        'label': 'Home',
      },
      {
        'image': _currentIndex == 1 ? Assets.bottomCard : Assets.bottomCardF,
        'label': 'Card',
      },
      {
        'image': _currentIndex == 2
            ? Assets.bottomBenifitsFill
            : Assets.bottomBenifits,
        'label': 'Benefits',
      },
      {
        'image': _currentIndex == 3 ? Assets.bottomHub : Assets.bottomHub,
        'label': 'Hub',
      },
    ];
  }

  void _onTabSelected(int index) {
    if (_currentIndex != index) {
      setState(() {
        _currentIndex = index;
        updateItems();
        _blinkController.forward(from: 0); // Trigger blink
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final double barHeight = Platform.isIOS ? 75 : 75;

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          // Main content
          BottomBar(
            fit: StackFit.expand,
            barColor: Colors.transparent,
            borderRadius: BorderRadius.circular(100),
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            showIcon: false,
            width: MediaQuery.of(context).size.width * 0.9,
            start: 2,
            end: 0,
            offset: 10,
            barAlignment: Alignment.bottomCenter,
            reverse: false,
            hideOnScroll: true,
            scrollOpposite: false,
            body: (context, controller) => AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeIn,
              switchOutCurve: Curves.easeOut,
              child: screens[_currentIndex],
            ),
            child: Stack(
              children: [
                Container(
                  height: barHeight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.black.withValues(alpha: 0.01),
                  ),
                ),
                LiquidGlassLayer(
                  settings: const LiquidGlassSettings(
                    thickness: 10,
                    blur: 3,
                    visibility: 2,
                    lightAngle: 2,
                    saturation: 0,
                    glassColor: Colors.transparent,
                  ),
                  child: LiquidGlass(
                    shape: LiquidRoundedSuperellipse(borderRadius: 100),
                    child: Container(
                      height: barHeight,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: kWhiteColor.withValues(alpha: 0.01),
                        border: Border.all(
                          color: kAppGreyColor.withValues(alpha: 0.1),
                          width: 2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12.0,
                            vertical: 6.0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: List.generate(items.length, (index) {
                              final isSelected = _currentIndex == index;
                              return Expanded(
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () => _onTabSelected(index),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        CommonImageView(
                                          svgPath: items[index]['image'],
                                          height: 20,
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          items[index]['label'],
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: isSelected
                                                ? FontWeight.w600
                                                : FontWeight.w400,
                                            color: kAppTextColor,
                                            fontFamily: "SFPRODISPLAY",
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 🔥 Blink Overlay Effect
          AnimatedBuilder(
            animation: _blinkAnimation,
            builder: (context, child) {
              return IgnorePointer(
                child: Container(
                  color: Colors.white.withValues(
                    alpha: _blinkAnimation.value * 0.3,
                  ), // blink overlay
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
