import 'package:blonix/providers/banner_provider.dart';
import 'package:blonix/view/widgets/banner_carousel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';

class BannerCarouselWidget extends ConsumerWidget {
  final Function(int)? onTabChange;

  const BannerCarouselWidget({super.key, this.onTabChange});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bannerState = ref.watch(bannerProvider);

    if (bannerState.isLoading) {
      return _buildBannerShimmer();
    }

    if (bannerState.error != null) {
      return const SizedBox.shrink();
    }

    if (bannerState.banners.isEmpty) {
      return const SizedBox.shrink();
    }

    final imageUrls = bannerState.banners
        .map((banner) => banner.imageUrl)
        .toList();

    return InkWell(
      onTap: () {
        if (onTabChange != null) {
          onTabChange!(1);
        }
      },
      child: BannerCarousel(
        imageUrls: imageUrls,
        height: 160,
        autoScrollDuration: const Duration(seconds: 3),
      ),
    );
  }

  Widget _buildBannerShimmer() {
    return Shimmer.fromColors(
      baseColor: const Color(0xFF1C1C1E),
      highlightColor: const Color(0xFF2C2C2E),
      child: Container(
        height: 160,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
