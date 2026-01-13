import 'dart:io';
import 'package:blonix/view/screens/hub/hub.dart';
import 'package:flutter/material.dart';
import 'package:flutter_floating_bottom_bar/flutter_floating_bottom_bar.dart';

import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/screens/dashboard/dashboard.dart';

import 'package:blonix/view/screens/dashboard/cards/card_root.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/screens/refer_and_earn/invite_friends_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key, this.currentIndex = 0});

  final int? currentIndex;

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar>
    with SingleTickerProviderStateMixin {
  late int _currentIndex;

  // final List<Widget> screens = [Dashboard(), ChooseCard(), Benefits(), Hub()];

  Widget _buildScreen(ScrollController controller) {
    switch (_currentIndex) {
      case 0:
        return Dashboard(controller: controller, onTabChange: _onTabSelected);
      case 1:
        return CardRoot(controller: controller, onTabChange: _onTabSelected);
      // case 2:
      //   return Benefits(controller: controller);
      case 2:
        return InviteFriendsScreen(
          controller: controller,
          onTabChange: _onTabSelected,
        );
      case 3:
        return Hub(controller: controller, onTabChange: _onTabSelected);
      default:
        return Dashboard(controller: controller);
    }
  }

  late AnimationController _blinkController;
  late Animation<double> _blinkAnimation;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.currentIndex ?? 0;
    // updateItems() removed to avoid context access in initState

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

  // updateItems() removed

  void _onTabSelected(int index) {
    if (_currentIndex != index) {
      setState(() {
        _currentIndex = index;
        // updateItems(); removed, build will handle it
        _blinkController.forward(from: 0); // Trigger blink
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // items moved here
    final List<Map<String, dynamic>> items = [
      {
        'image': _currentIndex == 0 ? Assets.bottomDashFill : Assets.bottomDash,
        'label': context.t.bottom_nav.home,
      },
      {
        'image': _currentIndex == 1 ? Assets.bottomCard : Assets.bottomCardF,
        'label': context.t.bottom_nav.card,
      },
      {
        'image': _currentIndex == 2
            ? Assets.bottomBenifitsFill
            : Assets.bottomBenifits,
        'label': context.t.bottom_nav.benefits,
      },
      {
        'image': _currentIndex == 3 ? Assets.bottomHub : Assets.bottomHub,
        'label': context.t.bottom_nav.hub,
      },
    ];

    final double barHeight = Platform.isIOS ? 75 : 75;

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          // Main content
          BottomBar(
            fit: StackFit.expand,
            barColor: Colors.transparent,
            borderRadius: BorderRadius.zero,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            showIcon: false,
            width: MediaQuery.of(context).size.width,
            start: 2,
            end: 0,
            offset: 0,
            barAlignment: Alignment.bottomCenter,
            reverse: false,
            hideOnScroll: false,
            scrollOpposite: false,
            body: (context, controller) => AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeIn,
              switchOutCurve: Curves.easeOut,
              child: _buildScreen(controller),
            ),
            child: Stack(
              children: [
                Container(
                  height: barHeight,
                  margin: const EdgeInsets.only(
                    left: 16.0,
                    right: 16.0,
                    bottom: 10.0,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(35),
                    color: kAppBottomNavColor.withAlpha(150),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(35),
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
