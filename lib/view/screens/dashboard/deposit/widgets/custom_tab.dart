import 'package:blonix/constant/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class LiquidGlassSegmentedControl extends StatefulWidget {
  final List<String> tabs;
  final Function(int)? onTabChanged;
  final int initialIndex;
  final double height;
  final double borderRadius;

  const LiquidGlassSegmentedControl({
    super.key,
    required this.tabs,
    this.onTabChanged,
    this.initialIndex = 0,
    this.height = 56,
    this.borderRadius = 28,
  });

  @override
  State<LiquidGlassSegmentedControl> createState() =>
      _LiquidGlassSegmentedControlState();
}

class _LiquidGlassSegmentedControlState
    extends State<LiquidGlassSegmentedControl> with SingleTickerProviderStateMixin {
  late int selectedIndex;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
    _tabController = TabController(
      length: widget.tabs.length,
      vsync: this,
      initialIndex: widget.initialIndex,
    );

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          selectedIndex = _tabController.index;
        });
        widget.onTabChanged?.call(_tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background container (for depth effect)
        Container(
          height: widget.height,
          decoration: BoxDecoration(
            color: kAppTextColor.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(widget.borderRadius),
          ),
        ),

        // Liquid Glass Layer
        LiquidGlassLayer(
          settings: const LiquidGlassSettings(
            thickness: 30,
            lightAngle: 2,
            lightIntensity: 0.2,
            ambientStrength: 0.5,
            blur: 20,
            visibility: 1,
            saturation: 0,
            glassColor: Colors.transparent,
          ),
          child: LiquidGlass(
            shape: LiquidRoundedSuperellipse(
              borderRadius: widget.borderRadius,
            ),
            child: Container(
              height: widget.height,
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: kAppTextColor.withValues(alpha: 0.01),
                borderRadius: BorderRadius.circular(widget.borderRadius),
                border: Border.all(
                  color: Color(0xff5E5E60).withValues(alpha: 0.5),
                  width: 1,
                ),
              ),
              child: TabBar(
                indicatorPadding:EdgeInsets.zero,
                controller: _tabController,
                padding:EdgeInsets.zero,
                labelPadding:EdgeInsets.zero,
                indicator: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(widget.borderRadius - 6),
                  boxShadow: [
                    BoxShadow(
                      color: kAppBGColor.withValues(alpha: 0.4),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white.withValues(alpha: 0.6),
                labelStyle: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                  fontFamily: "SFPRODISPLAY",
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                  fontFamily: "SFPRODISPLAY",
                ),
                tabs: widget.tabs.map((tab) => Tab(text: tab)).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}