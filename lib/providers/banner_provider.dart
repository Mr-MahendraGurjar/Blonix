import 'package:blonix/data/repository/banner_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Banner {
  final String id;
  final String imageUrl;
  final String bannerType;
  final int order;
  final bool isActive;

  Banner({
    required this.id,
    required this.imageUrl,
    required this.bannerType,
    required this.order,
    required this.isActive,
  });

  factory Banner.fromJson(Map<String, dynamic> json) {
    return Banner(
      id: json['_id'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      bannerType: json['bannerType'] ?? '',
      order: json['order'] ?? 0,
      isActive: json['isActive'] ?? false,
    );
  }
}

class BannerState {
  final List<Banner> banners;
  final bool isLoading;
  final String? error;

  BannerState({
    this.banners = const [],
    this.isLoading = false,
    this.error,
  });

  BannerState copyWith({
    List<Banner>? banners,
    bool? isLoading,
    String? error,
  }) {
    return BannerState(
      banners: banners ?? this.banners,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class BannerNotifier extends Notifier<BannerState> {
  final BannerRepository _bannerRepository = BannerRepository();

  @override
  BannerState build() {
    return BannerState();
  }

  Future<void> fetchBanners(String bannerType) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        state = state.copyWith(
          isLoading: false,
          error: 'User not authenticated',
        );
        return;
      }

      final response = await _bannerRepository.getBanners(token, bannerType);
      final bannersData = response['data']['banners'] as List;
      
      final banners = bannersData
          .map((json) => Banner.fromJson(json as Map<String, dynamic>))
          .toList();

      // Filter only active banners and sort by order
      final activeBanners = banners
          .where((banner) => banner.isActive)
          .toList()
        ..sort((a, b) => a.order.compareTo(b.order));

      state = state.copyWith(
        banners: activeBanners,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      String errorMessage = 'Failed to fetch banners';
      if (e is DioException && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      state = state.copyWith(
        isLoading: false,
        error: errorMessage,
      );
    }
  }
}

final bannerProvider = NotifierProvider<BannerNotifier, BannerState>(() {
  return BannerNotifier();
});
