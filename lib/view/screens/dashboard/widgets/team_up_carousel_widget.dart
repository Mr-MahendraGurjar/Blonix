import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../i18n/strings.g.dart';

class TeamUpCarouselWidget extends ConsumerStatefulWidget {
  const TeamUpCarouselWidget({super.key});

  @override
  ConsumerState<TeamUpCarouselWidget> createState() => _TeamUpCarouselWidgetState();
}

class _TeamUpCarouselWidgetState extends ConsumerState<TeamUpCarouselWidget> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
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
        SizedBox(
          height: 120,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: 3,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                child: Stack(
                  children: [
                    Container(
                      clipBehavior: Clip.hardEdge,
                      height: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                CommonImageView(
                                  height: 120,
                                  width: double.infinity,
                                  imagePath: Assets.imagesCardTwo,
                                  fit: BoxFit.fill,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned.fill(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  MyText(
                                    text: context.t.dashboard.team_up.deal,
                                    size: 8,
                                  ),
                                  SizedBox(height: 3),
                                  MyText(
                                    text: context.t.dashboard.team_up.title,
                                    size: 15,
                                    weight: FontWeight.w600,
                                  ),
                                  SizedBox(height: 3),
                                  MyText(
                                    text: context.t.dashboard.team_up.subtitle,
                                    size: 6,
                                    fontFamily: "SFPRODISPLAY",
                                    color: kAppGreyColor,
                                  ),
                                  SizedBox(height: 3),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: kWhiteColor,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: MyText(
                                text: context.t.buttons.apply_now,
                                size: 10,
                                weight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            3,
            (index) => Container(
              margin: EdgeInsets.symmetric(horizontal: 2),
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
