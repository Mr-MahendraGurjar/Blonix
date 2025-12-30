import 'package:blonix/constant/app_colors.dart';
import 'package:flutter/material.dart';

class LevelData {
  final int level;
  final int currentProgress;
  final int totalProgress;
  final String cardActivation;
  final String transactions;
  final String tier2;
  final Color bgColor;

  LevelData({
    required this.level,
    required this.currentProgress,
    required this.totalProgress,
    required this.cardActivation,
    required this.transactions,
    required this.tier2,
    required this.bgColor,
  });
}

class LevelRewardsListView extends StatefulWidget {
  LevelRewardsListView({super.key});

  final List<LevelData> levels = [
    LevelData(
      level: 1,
      currentProgress: 3,
      totalProgress: 10,
      cardActivation: '20%',
      transactions: '0.05%',
      tier2: '10%',
      bgColor: const Color(0xFFFF6BCB),
    ),
    LevelData(
      level: 2,
      currentProgress: 7,
      totalProgress: 15,
      cardActivation: '25%',
      transactions: '0.08%',
      tier2: '15%',
      bgColor: const Color.fromARGB(255, 131, 137, 252),
    ),
    LevelData(
      level: 3,
      currentProgress: 12,
      totalProgress: 20,
      cardActivation: '30%',
      transactions: '0.10%',
      tier2: '20%',
      bgColor: const Color.fromARGB(255, 250, 204, 88),
    ),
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
            itemCount: widget.levels.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
                child: LevelRewardCard(data: widget.levels[index]),
              );
            },
          ),
        ),
        // Page Indicators
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.levels.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 12 : 8,
                height: _currentPage == index ? 12 : 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPage == index
                      ? const Color(0xFFFF6BCB)
                      : const Color(0xFFFF6BCB).withOpacity(0.3),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class LevelRewardCard extends StatelessWidget {
  final LevelData data;

  const LevelRewardCard({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFF6BCB), data.bgColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6BCB).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Current Level Badge
          Align(
            alignment: Alignment.topRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: kWhiteColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(16.0),
                  bottomLeft: Radius.circular(16.0),
                ),
              ),
              child: const Text(
                'Current Level',
                style: TextStyle(
                  color: kAppSecondaryColor,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          // Level and Progress Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                // Level Icon and Text
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: kWhiteColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    color: kWhiteColor,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'LV${data.level}',
                  style: const TextStyle(
                    color: kWhiteColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 16),
                // Progress Bar
                Expanded(
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: data.currentProgress / data.totalProgress,
                          minHeight: 8,
                          backgroundColor: kWhiteColor.withOpacity(0.3),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            kWhiteColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // Progress Text
                Text(
                  '${data.currentProgress} / ${data.totalProgress}',
                  style: const TextStyle(
                    color: kWhiteColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Rewards Section
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: _buildRewardItem(
                    title: 'Card Activation',
                    value: data.cardActivation,
                  ),
                ),
                Container(
                  width: 1,
                  height: 80,
                  color: Colors.white.withOpacity(0.3),
                ),
                Expanded(
                  child: _buildRewardItem(
                    title: 'Transactions',
                    value: data.transactions,
                  ),
                ),
                Container(
                  width: 1,
                  height: 80,
                  color: Colors.white.withOpacity(0.3),
                ),
                Expanded(
                  child: _buildRewardItem(title: 'Tier 2', value: data.tier2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRewardItem({required String title, required String value}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.4), width: 1),
          ),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
