import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/models/three_ds_model.dart';
import 'package:blonix/providers/banner_provider.dart';
import 'package:blonix/providers/transaction_provider.dart';
import 'package:blonix/providers/wallet_provider.dart';
import 'package:blonix/providers/exchange_rate_provider.dart';
import 'package:blonix/view/screens/three_ds_verification/three_ds_screen.dart';
import 'package:blonix/view/screens/profile/profile.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../generated/assets.dart';
import '../../../i18n/strings.g.dart';
import 'notifications_screen.dart';
import 'transaction_history_screen.dart';
import 'widgets/action_buttons_widget.dart';
import 'widgets/balance_section_widget.dart';
import 'widgets/banner_carousel_widget.dart';
import 'widgets/currency_cards_widget.dart';
import 'widgets/physical_card_widget.dart';
import 'widgets/team_up_carousel_widget.dart';
import 'widgets/transaction_list_widget.dart';

class Dashboard extends ConsumerStatefulWidget {
  const Dashboard({super.key, this.controller, this.onTabChange});

  final ScrollController? controller;
  final Function(int)? onTabChange;

  @override
  ConsumerState<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends ConsumerState<Dashboard> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Fetch banners, transactions, wallet, and exchange rates when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(bannerProvider.notifier).fetchBanners('card-promo');
      ref.read(transactionProvider.notifier).fetchTransactions();
      ref.read(walletProvider.notifier).fetchWallet();
      ref.read(exchangeRateProvider.notifier).fetchRates();
      
      // Check if app was opened from a notification
      _checkInitialNotification();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Refresh wallet when app comes to foreground
      ref.read(walletProvider.notifier).fetchWallet();
      ref.read(transactionProvider.notifier).fetchTransactions();
    }
  }

  /// Check if app was opened from a notification (killed/terminated state)
  Future<void> _checkInitialNotification() async {
    try {
      debugPrint('📬 [Dashboard] Checking if app was opened from notification');
      
      final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
      
      if (initialMessage != null) {
        debugPrint('✅ [Dashboard] App was opened from notification');
        debugPrint('   Type: ${initialMessage.data['type']}');
        
        // Handle the notification based on type
        _handleNotificationTap(initialMessage);
      } else {
        debugPrint('📭 [Dashboard] No initial notification found');
      }
    } catch (e) {
      debugPrint('❌ [Dashboard] Error checking initial notification: $e');
    }
  }

  /// Handle notification tap based on notification type
  void _handleNotificationTap(RemoteMessage message) {
    try {
      final type = message.data['type'];
      
      switch (type) {
        case '3ds_verification_required':
          _handle3DSNotification(message);
          break;
        
        case 'transaction':
          debugPrint('📬 [Dashboard] Transaction notification - TODO: Navigate to transaction');
          // TODO: Navigate to transaction detail screen
          break;
        
        case 'card_status':
          debugPrint('📬 [Dashboard] Card status notification - TODO: Navigate to card');
          // TODO: Navigate to card screen
          break;
        
        default:
          debugPrint('📬 [Dashboard] Unknown notification type: $type - navigating to notifications');
          _navigateToNotificationsScreen();
          break;
      }
    } catch (e) {
      debugPrint('❌ [Dashboard] Error handling notification tap: $e');
    }
  }

  /// Fallback: navigate to notifications screen when type is unknown or unhandled
  void _navigateToNotificationsScreen() {
    if (!mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const NotificationsScreen(),
      ),
    );
    debugPrint('✅ [Dashboard] Navigated to notifications screen');
  }

  /// Handle 3DS verification notification
  void _handle3DSNotification(RemoteMessage message) {
    try {
      final data = message.data;
      
      // Parse expiresInSeconds
      int expiresInSeconds = 0;
      if (data['expiresInSeconds'] != null) {
        expiresInSeconds = int.tryParse(data['expiresInSeconds'].toString()) ?? 0;
      }
      
      // Create ThreeDSModel from notification data
      final verification = ThreeDSModel(
        type: data['type'] ?? '3ds_verification_required',
        title: message.notification?.title ?? '3DS Verification Required',
        message: message.notification?.body ?? 'Please verify your transaction',
        authId: data['authId'] ?? '',
        cardId: data['cardId'] ?? '',
        transactionAmount: data['transactionAmount']?.toString() ?? '0',
        transactionCurrency: data['transactionCurrency'] ?? '',
        cardPan: data['cardPan'] ?? '**** ****',
        merchantName: data['merchantName'] ?? 'Merchant',
        expiresAt: data['expiresAt'] ?? '',
        expiresInSeconds: expiresInSeconds,
        createdAt: data['createdAt'] ?? DateTime.now().toIso8601String(),
        actionRequired: data['actionRequired'] ?? 'verify',
      );
      
      debugPrint('🔐 [Dashboard] Opening 3DS verification screen');
      debugPrint('   Auth ID: ${verification.authId}');
      debugPrint('   Amount: ${verification.transactionAmount} ${verification.transactionCurrency}');
      
      // Navigate to 3DS verification screen
      if (mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ThreeDSScreen(verification: verification),
            fullscreenDialog: true,
          ),
        );
        debugPrint('✅ [Dashboard] 3DS verification screen opened');
      }
    } catch (e) {
      debugPrint('❌ [Dashboard] Error handling 3DS notification: $e');
    }
  }

  /// Refresh all dashboard data
  Future<void> _refreshDashboard() async {
    try {
      await Future.wait([
        ref.read(bannerProvider.notifier).fetchBanners('card-promo'),
        ref.read(transactionProvider.notifier).fetchTransactions(),
        ref.read(walletProvider.notifier).fetchWallet(),
        ref.read(exchangeRateProvider.notifier).fetchRates(),
      ]);
    } catch (e) {
      debugPrint('❌ [Dashboard] Error refreshing data: $e');
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kAppBGColor,
        leading: IconButton(
          icon: CommonImageView(svgPath: Assets.iconsPer),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Profile()),
            );
          },
        ),
        centerTitle: true,
        title: MyText(
          text: context.t.dashboard.title,
          size: 17,
          weight: FontWeight.w700,
          fontFamily: "SFPRODISPLAY",
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationsScreen(),
                ),
              );
            },
            icon: CommonImageView(svgPath: Assets.iconsNotification),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshDashboard,
        color: kAppPrimaryColor,
        child: SingleChildScrollView(
          controller: widget.controller,
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              // Total Balance Section
              const BalanceSectionWidget(),
              const SizedBox(height: 24),

              // Action Buttons Row
              ActionButtonsWidget(onTabChange: widget.onTabChange),
              const SizedBox(height: 32),

              // Currency Cards
              const CurrencyCardsWidget(),
              const SizedBox(height: 24),

              // Banner Carousel
              BannerCarouselWidget(onTabChange: widget.onTabChange),
              const SizedBox(height: 24),

              // Stack(
              //   children: [
              //     GestureDetector(
              //       onTap: () {
              //         if (widget.onTabChange != null) {
              //           widget.onTabChange!(1);
              //         }
              //       },
              //       child: Container(
              //         height: 120,
              //         decoration: BoxDecoration(
              //           borderRadius: BorderRadius.circular(6),
              //           color: Color(0xff8C8C8C).withValues(alpha: 0.15),
              //         ),
              //         child: Row(
              //           children: [
              //             Expanded(
              //               child: Column(
              //                 mainAxisAlignment: MainAxisAlignment.end,
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   CommonImageView(
              //                     height: 110,
              //                     imagePath: Assets
              //                         .imagesCardBg, // Add your gradient card image
              //                     fit: BoxFit.contain,
              //                   ),
              //                 ],
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     ),
              //     Positioned.fill(
              //       child: Padding(
              //         padding: const EdgeInsets.only(right: 13.0),
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.end,
              //           mainAxisAlignment: MainAxisAlignment.center,
              //           children: [
              //             MyText(
              //               text: context.t.dashboard.apply_card.apply_for,
              //               weight: FontWeight.w500,
              //             ),
              //             SizedBox(height: 3),
              //             CommonImageView(
              //               imagePath: Assets.imagesAppName,
              //               height: 14,
              //             ),
              //             SizedBox(height: 3),
              //             MyText(
              //               text: context.t.dashboard.apply_card.card_today,
              //               weight: FontWeight.w500,
              //             ),
              //             MyText(
              //               text: context.t.dashboard.apply_card.subtitle,
              //               size: 6,
              //               fontFamily: "SFPRODISPLAY",
              //               color: kAppGreyColor,
              //             ),
              //             SizedBox(height: 3),
              //             Container(
              //               padding: EdgeInsets.symmetric(
              //                 horizontal: 16,
              //                 vertical: 4,
              //               ),
              //               decoration: BoxDecoration(
              //                 color: kWhiteColor,
              //                 borderRadius: BorderRadius.circular(16),
              //               ),
              //               child: MyText(
              //                 text: context.t.buttons.apply_now,
              //                 size: 10,
              //                 weight: FontWeight.w600,
              //                 color: Colors.black,
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     ),
              //   ],
              // ),

              // Transaction History Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyText(
                    text: context.t.dashboard.transaction_history,
                    size: 18,
                    weight: FontWeight.w600,
                    color: kWhiteColor,
                    fontFamily: "SFPRODISPLAY",
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TransactionHistoryScreen(),
                        ),
                      );
                    },
                    child: MyText(
                      text: 'View All',
                      color: kAppPrimaryColor,
                      size: 14,
                      weight: FontWeight.w600,
                      fontFamily: "SFPRODISPLAY",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Transaction List
              const TransactionListWidget(),

              const SizedBox(height: 24),

              // Team Up Carousel
              const TeamUpCarouselWidget(),

              const SizedBox(height: 20),

              // Physical Card Widget
              const PhysicalCardWidget(),

              const SizedBox(height: 150),
              ],
            ),
          ),
        ),
      ),
    );
  }

}
