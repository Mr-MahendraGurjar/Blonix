// import 'package:flutter/material.dart';
// import 'package:wonder_land/constant/app_colors.dart';
//
//
// class ModernStepper extends StatefulWidget {
//   final int totalSteps;
//   final int currentStep;
//   final Color activeColor;
//   final Color inactiveColor;
//   final double stepSize;
//   final double lineHeight;
//   final EdgeInsets padding;
//
//   const ModernStepper({
//     super.key,
//     required this.totalSteps,
//     required this.currentStep,
//     this.activeColor = kAppPrimaryColor,
//     this.inactiveColor = const Color(0xffD9D9D9),
//     this.stepSize = 20.0,
//     this.lineHeight = 4.0,
//     this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
//   });
//
//   @override
//   State<ModernStepper> createState() => _ModernStepperState();
// }
//
// class _ModernStepperState extends State<ModernStepper>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       duration: Duration(milliseconds: 500),
//       vsync: this,
//     );
//     _animationController.forward();
//   }
//
//   @override
//   void didUpdateWidget(ModernStepper oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.currentStep != widget.currentStep) {
//       _animationController.forward(from: 0.0);
//     }
//   }
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: widget.padding,
//       child: SizedBox(
//         height: widget.stepSize,
//         child: Stack(
//           children: [
//             // Background line (inactive)
//             Positioned.fill(
//               child: Align(
//                 alignment: Alignment.center,
//                 child: Container(
//                   height: widget.lineHeight,
//                   decoration: BoxDecoration(
//                     color: widget.inactiveColor,
//                     borderRadius: BorderRadius.circular(widget.lineHeight / 2),
//                   ),
//                 ),
//               ),
//             ),
//
//             // Active line (animated progress)
//             Positioned.fill(
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: AnimatedBuilder(
//                   animation: _animationController,
//                   builder: (context, child) {
//                     final progress = widget.currentStep / (widget.totalSteps - 1);
//                     return FractionallySizedBox(
//                       widthFactor: progress * _animationController.value,
//                       child: Container(
//                         height: widget.lineHeight,
//                         decoration: BoxDecoration(
//                           color: widget.activeColor,
//                           borderRadius: BorderRadius.circular(widget.lineHeight / 2),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//
//             // Step circles
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: List.generate(
//                 widget.totalSteps,
//                     (index) => _buildStepCircle(index),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStepCircle(int index) {
//     final isCompleted = index < widget.currentStep;
//     final isActive = index == widget.currentStep;
//     final isFuture = index > widget.currentStep;
//
//     Color circleColor;
//     Color innerCircleColor;
//     double innerCircleSize;
//
//     if (isCompleted) {
//       circleColor = widget.activeColor;
//       innerCircleColor = Colors.white;
//       innerCircleSize = widget.stepSize * 0.35;
//     } else if (isActive) {
//       circleColor = widget.activeColor;
//       innerCircleColor = Colors.white;
//       innerCircleSize = widget.stepSize * 0.35;
//     } else {
//       circleColor = widget.inactiveColor;
//       innerCircleColor = Colors.white;
//       innerCircleSize = widget.stepSize * 0.35;
//     }
//
//     return AnimatedBuilder(
//       animation: _animationController,
//       builder: (context, child) {
//         return TweenAnimationBuilder<double>(
//           duration: Duration(milliseconds: 400),
//           curve: Curves.easeOut,
//           tween: Tween(
//             begin: 1.0,
//             end: isActive ? 1.10 : 1.0,
//           ),
//           builder: (context, scale, child) {
//             return Transform.scale(
//               scale: scale,
//               child: Container(
//                 width: widget.stepSize,
//                 height: widget.stepSize,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: circleColor,
//                   boxShadow: isActive
//                       ? [
//                     BoxShadow(
//                       color: widget.activeColor.withValues(alpha: 0.3),
//                       blurRadius: 12,
//                       spreadRadius: 2,
//                       offset: Offset(0, 4),
//                     ),
//                   ]
//                       : [],
//                 ),
//                 child: Center(
//                   child: AnimatedContainer(
//                     duration: Duration(milliseconds: 300),
//                     width: innerCircleSize,
//                     height: innerCircleSize,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: innerCircleColor,
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }
//
