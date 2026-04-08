import 'package:blonix/constant/app_colors.dart';
import 'package:flutter/material.dart';

class LevelRewardsListView extends StatefulWidget {
  const LevelRewardsListView({super.key});

  static const List<String> levelImagePaths = [
    'assets/images/lvl_1.png',
    'assets/images/lvl_2.png',
    'assets/images/lvl_3.png',
  ];

  @override
  State<LevelRewardsListView> createState() => _LevelRewardsListViewState();
}

class _LevelRewardsListViewState extends State<LevelRewardsListView> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            itemCount: LevelRewardsListView.levelImagePaths.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.only(right: 8, top: 16, bottom: 16),
                child: LevelRewardCard(imagePath: LevelRewardsListView.levelImagePaths[index]),
              );
            },
          ),
        ),
        // Page indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            LevelRewardsListView.levelImagePaths.length,
            (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              width: _currentPage == index ? 16 : 4,
              height: 4,
              decoration: BoxDecoration(
                color: _currentPage == index ? kAppTextColor : kAppGreyColor,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class LevelRewardCard extends StatelessWidget {
  final String imagePath;

  const LevelRewardCard({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.asset(
        imagePath,
        fit: BoxFit.fill,
        width: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 160,
            decoration: BoxDecoration(color: Colors.grey.shade800, borderRadius: BorderRadius.circular(20)),
            alignment: Alignment.center,
            child: const Icon(Icons.image_not_supported, color: Colors.white54),
          );
        },
      ),
    );
  }
}
