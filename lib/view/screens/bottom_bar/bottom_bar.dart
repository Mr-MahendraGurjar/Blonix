import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/screens/dashboard/dashboard.dart';
import 'package:blonix/view/screens/dashboard/cards/card_root.dart';
import 'package:blonix/view/screens/refer_and_earn/invite_friends_screen.dart';
import 'package:blonix/view/screens/hub/hub.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/i18n/strings.g.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key, this.currentIndex = 0});

  final int? currentIndex;

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar>
    with SingleTickerProviderStateMixin {
  late int _currentIndex;

  late AnimationController _blinkController;
  late Animation<double> _blinkAnimation;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.currentIndex ?? 0;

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

  void _onTabSelected(int index) {
    if (_currentIndex != index) {
      setState(() {
        _currentIndex = index;
        _blinkController.forward(from: 0);
      });
    }
  }

  Widget _buildScreen(ScrollController controller) {
    switch (_currentIndex) {
      case 0:
        return Dashboard(controller: controller, onTabChange: _onTabSelected);
      case 1:
        return CardRoot(controller: controller, onTabChange: _onTabSelected);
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

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'active': Assets.bottomDashFill,
        'inactive': Assets.bottomDash,
        'label': context.t.bottom_nav.home,
      },
      {
        'active': Assets.bottomCardF,
        'inactive': Assets.bottomCard,
        'label': context.t.bottom_nav.card,
      },
      {
        'active': Assets.bottomBenifitsFill,
        'inactive': Assets.bottomBenifits,
        'label': context.t.bottom_nav.benefits,
      },
      {
        'active': Assets.bottomHub,
        'inactive': Assets.bottomHub,
        'label': context.t.bottom_nav.hub,
      },
    ];

    final double barHeight = Platform.isIOS ? 75 : 72;

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          /// ================= MAIN CONTENT =================
          Builder(
            builder: (context) {
              final controller = ScrollController();
              return _buildScreen(controller);
            },
          ),

          /// ================= GLASS BOTTOM BAR =================
          Positioned(
            left: 16,
            right: 16,
            bottom: 10,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(35),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  height: barHeight,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(25), // 👈 glass veil
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: Row(
                    children: List.generate(items.length, (index) {
                      final isSelected = _currentIndex == index;

                      return Expanded(
                        child: InkWell(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () => _onTabSelected(index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeOutCubic,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AnimatedScale(
                                  scale: isSelected ? 1.1 : 1.0,
                                  duration: const Duration(milliseconds: 200),
                                  child: CommonImageView(
                                    svgColor: isSelected
                                        ? kAppSecondaryColor
                                        : kWhiteColor,
                                    svgPath: isSelected
                                        ? items[index]['active']
                                        : items[index]['inactive'],
                                    height: 20,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  items[index]['label']!,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    color: kAppTextColor,
                                    fontFamily: 'SFPRODISPLAY',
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

          /// ================= BLINK EFFECT =================
          AnimatedBuilder(
            animation: _blinkAnimation,
            builder: (_, __) {
              return IgnorePointer(
                child: Container(
                  color: Colors.white.withOpacity(_blinkAnimation.value * 0.25),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
