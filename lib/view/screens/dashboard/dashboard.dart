import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/models/three_ds_model.dart';
import 'package:blonix/providers/banner_provider.dart';
import 'package:blonix/providers/transaction_provider.dart';
import 'package:blonix/providers/wallet_provider.dart';
import 'package:blonix/providers/exchange_rate_provider.dart';
import 'package:blonix/view/screens/three_ds_verification/three_ds_screen.dart';
import 'package:blonix/view/screens/dashboard/deposit/select_currency.dart';
import 'package:blonix/view/screens/profile/profile.dart';
import 'package:blonix/view/widgets/banner_carousel.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/rich_texts.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:blonix/view/screens/dashboard/apply_card/apply_card.dart';

import 'package:blonix/view/screens/dashboard/send/qr_scanner_screen.dart';
import 'package:blonix/view/screens/hub/widgets/coming_soon_dialog.dart';
import 'package:blonix/view/widgets/my_button.dart';
import '../../../generated/assets.dart';
import '../../../i18n/strings.g.dart';
import 'earn/withdraw_bottom_sheet.dart';
import 'send/send_bottom_sheet.dart';

class Dashboard extends ConsumerStatefulWidget {
  const Dashboard({super.key, this.controller, this.onTabChange});

  final ScrollController? controller;
  final Function(int)? onTabChange;

  @override
  ConsumerState<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends ConsumerState<Dashboard> {
  late PageController _pageController;
  int _currentPage = 0;
  bool _isBalanceHidden = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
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
          debugPrint('📬 [Dashboard] Unknown notification type: $type');
          break;
      }
    } catch (e) {
      debugPrint('❌ [Dashboard] Error handling notification tap: $e');
    }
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

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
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
            onPressed: () {},
            icon: CommonImageView(svgPath: Assets.iconsNotification),
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: widget.controller,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Total Balance Section
              Row(
                children: [
                  MyText(
                    text: context.t.dashboard.total_balance,
                    size: 13,
                    weight: FontWeight.w600,
                    color: kAppGreyColor,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1,
                  ),
                  SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isBalanceHidden = !_isBalanceHidden;
                      });
                    },
                    child: CommonImageView(svgPath: Assets.iconsHide),
                  ),
                ],
              ),
              SizedBox(height: 12),
              _isBalanceHidden
                  ? Texts(
                      children: [
                        TextSpan(
                          text: "\$ ",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: kAppGreyColor,
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ),
                        TextSpan(
                          text: "••••••",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: kAppTextColor,
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ),
                      ],
                    )
                  : Texts(
                      children: [
                        TextSpan(
                          text: "\$ ",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: kAppGreyColor,
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ),
                        TextSpan(
                          text: "100.",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: kAppTextColor,
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ),
                        TextSpan(
                          text: "00",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: kAppGreyColor,
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ),
                      ],
                    ),
              SizedBox(height: 24),

              // Action Buttons Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildActionButton(
                    icon: Assets.iconsAdd,
                    label: context.t.buttons.deposit,
                    color: kAppPrimaryColor,
                    onTapped: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              SelectCurrency(isDepositSelected: true),
                        ),
                      );
                    },
                  ),
                  _buildActionButton(
                    icon: Assets.iconsSend,
                    label: context.t.buttons.send,
                    color: Colors.grey[800]!,
                    onTapped: () async {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(builder: (context) => Payout()),
                      // );
                      await showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.black,
                        useRootNavigator: true,
                        builder: (context) => SendBottomSheet(),
                      );
                    },
                  ),
                  _buildActionButton(
                    icon: Assets.iconsScan,
                    label: context.t.buttons.scan,
                    color: Colors.grey[800]!,
                    onTapped: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const QRScannerScreen(),
                        ),
                      );
                    },
                  ),
                  _buildActionButton(
                    icon: Assets.iconsWith,
                    label: context.t.buttons.withdraw,
                    color: Colors.grey[800]!,
                    onTapped: () async {
                      await showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.black,
                        useRootNavigator: true,
                        builder: (context) => WithdrawBottomSheet(),
                      );
                    },
                  ),
                  _buildActionButton(
                    icon: Assets.iconsMore,
                    label: context.t.buttons.more,
                    color: Colors.grey[800]!,
                    onTapped: () {
                      if (widget.onTabChange != null) {
                        widget.onTabChange!(3);
                      } else {
                        ComingSoonDialog.show(context, context.t.buttons.more);
                      }
                    },
                  ),
                ],
              ),

              SizedBox(height: 32),

              // Currency Cards
              Consumer(
                builder: (context, ref, _) {
                  final walletState = ref.watch(walletProvider);
                  final exchangeRateState = ref.watch(exchangeRateProvider);
                  
                  final usdtBalance = walletState.usdtBalance;
                  final usdtAmount = double.tryParse(usdtBalance) ?? 0.0;
                  
                  // Calculate USD equivalent using real-time exchange rate
                  final usdEquivalent = usdtAmount * exchangeRateState.usdtToUsd;

                  return Row(
                    children: [
                      Expanded(
                        child: _buildCurrencyCard(
                          currency: "USDT",
                          amount: usdtBalance,
                          subtitle: "≈ \$${usdEquivalent.toStringAsFixed(2)} USD",
                          icon: Assets.currencyCryptocurrencyColorUsdt,
                          isLoading: walletState.isLoading || exchangeRateState.isLoading,
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: _buildCurrencyCard(
                          currency: "USDC",
                          amount: "\$0.00",
                          subtitle: "≈ 0.00 USD",
                          icon: Assets.currencyCryptocurrencyColorUsdc,
                          comingSoon: true,
                        ),
                      ),
                    ],
                  );
                },
              ),

              SizedBox(height: 24),

              // Banner Carousel
              Consumer(
                builder: (context, ref, _) {
                  final bannerState = ref.watch(bannerProvider);

                  if (bannerState.isLoading) {
                    return const SizedBox(
                      height: 180,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: kAppPrimaryColor,
                        ),
                      ),
                    );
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
                      if (widget.onTabChange != null) {
                        widget.onTabChange!(1);
                      }
                    },
                    child: BannerCarousel(
                      imageUrls: imageUrls,
                      height: 160,
                      autoScrollDuration: const Duration(seconds: 3),
                    ),
                  );
                },
              ),

              SizedBox(height: 24),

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
                  Row(
                    children: [
                      MyText(
                        text: context.t.dashboard.monthly,
                        size: 14,
                        weight: FontWeight.w500,
                        color: kAppGreyColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: kAppGreyColor.withValues(alpha: 0.6),
                        size: 20,
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 20),

              // Transaction List
              Consumer(
                builder: (context, ref, _) {
                  final transactionState = ref.watch(transactionProvider);

                  if (transactionState.isLoading) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20.0),
                        child: CircularProgressIndicator(
                          color: kAppPrimaryColor,
                        ),
                      ),
                    );
                  }

                  if (transactionState.error != null) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          children: [
                            MyText(
                              text: transactionState.error!,
                              color: kAppRedColor,
                              size: 14,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 10),
                            MyButton.filled(
                              buttonText: 'Retry',
                              onTap: () {
                                ref.read(transactionProvider.notifier).refresh();
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  if (transactionState.transactions.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: MyText(
                          text: 'No transactions yet',
                          color: kAppGreyColor,
                          size: 14,
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: [
                      ...transactionState.transactions.take(4).map((transaction) {
                        return _buildTransactionItem(
                          name: transaction.asset,
                          date: _formatDate(transaction.createdAt),
                          amount: transaction.displayAmount,
                          subtitle: transaction.status,
                          isPositive: transaction.isDeposit,
                          txHash: transaction.txHash,
                        );
                      }).toList(),
                      if (transactionState.transactions.length > 4)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: TextButton(
                            onPressed: () {
                              // TODO: Navigate to full transaction history
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (context) => TransactionHistoryScreen(),
                              //   ),
                              // );
                            },
                            child: MyText(
                              text: 'View All',
                              color: kAppPrimaryColor,
                              size: 14,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),

              SizedBox(height: 24),

              SizedBox(
                height: 120,
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: 3, // Change this to your number of cards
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        MyText(
                                          text:
                                              context.t.dashboard.team_up.deal,
                                          size: 8,
                                        ),
                                        SizedBox(height: 3),
                                        MyText(
                                          text:
                                              context.t.dashboard.team_up.title,
                                          size: 15,
                                          weight: FontWeight.w600,
                                        ),
                                        SizedBox(height: 3),
                                        MyText(
                                          text: context
                                              .t
                                              .dashboard
                                              .team_up
                                              .subtitle,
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
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Expanded(
              //       child: GestureDetector(
              //         onTap: () {
              //           Navigator.push(
              //             context,
              //             MaterialPageRoute(
              //               builder: (context) => SentToBlonixUser(),
              //             ),
              //           );
              //         },
              //         child: Container(
              //           height: 48,
              //           decoration: BoxDecoration(
              //             borderRadius: BorderRadius.circular(10),
              //             color: kAppPrimaryColor,
              //           ),
              //           child: Row(
              //             mainAxisAlignment: MainAxisAlignment.center,
              //             children: [
              //               CommonImageView(svgPath: Assets.iconsSend),
              //               SizedBox(width: 8),
              //               MyText(
              //                 text: context.t.buttons.send,
              //                 color: kWhiteColor,
              //                 size: 14,
              //                 weight: FontWeight.w700,
              //               ),
              //             ],
              //           ),
              //         ),
              //       ),
              //     ),
              //     SizedBox(width: 15),
              //     Expanded(
              //       child: GestureDetector(
              //         onTap: () {
              //           Navigator.push(
              //             context,
              //             MaterialPageRoute(builder: (context) => Deposit()),
              //           );
              //         },
              //         child: Container(
              //           height: 48,
              //           decoration: BoxDecoration(
              //             borderRadius: BorderRadius.circular(10),
              //             color: kWhiteColor,
              //             border: Border.all(color: kAppPrimaryColor, width: 1),
              //           ),
              //           child: Row(
              //             mainAxisAlignment: MainAxisAlignment.center,
              //             children: [
              //               CommonImageView(svgPath: Assets.iconsDep),
              //               SizedBox(width: 8),
              //               MyText(
              //                 text: context.t.buttons.deposit,
              //                 color: kAppPrimaryColor,
              //                 size: 14,
              //                 weight: FontWeight.w700,
              //               ),
              //             ],
              //           ),
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
              // SizedBox(height: 20),
              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: kWhiteColor,
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 4),
                      blurRadius: 20,
                      spreadRadius: 0,
                      color: Colors.black.withValues(alpha: 0.06),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    MyText(
                      text: context.t.dashboard.physical_card.title,
                      size: 14,
                      weight: FontWeight.w700,
                      color: Colors.black,
                    ),
                    SizedBox(height: 5),
                    MyText(
                      text: context.t.dashboard.physical_card.subtitle,
                      size: 10,
                      weight: FontWeight.w400,
                      color: kAppGreyColor,
                    ),
                    SizedBox(height: 15),
                    MyButton.filled(
                      height: 35,
                      buttonText: context.t.buttons.apply_now,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChooseCard(initialIndex: 1),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3, // Change this to your number of cards
                  (index) => Container(
                    margin: EdgeInsets.symmetric(horizontal: 2),
                    width: _currentPage == index ? 16 : 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? kAppTextColor
                          : kAppGreyColor,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 150),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String icon,
    required String label,
    required VoidCallback onTapped,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTapped,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 8),
            decoration: BoxDecoration(
              color: color ?? kAppGreyColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [CommonImageView(svgPath: icon)],
            ),
          ),
          SizedBox(height: 8),
          MyText(
            text: label,
            size: 12,
            weight: FontWeight.w500,
            fontFamily: "SFPRODISPLAY",
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyCard({
    required String currency,
    required String amount,
    required String subtitle,
    required String icon,
    bool comingSoon = false,
    bool isLoading = false,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kWhiteColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kWhiteColor.withValues(alpha: 0.1), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CommonImageView(svgPath: icon),
              SizedBox(width: 8),
              MyText(
                text: currency,
                size: 12,
                weight: FontWeight.w500,
                color: kAppGreyColor,
              ),
              if (comingSoon) ...[
                SizedBox(width: 6),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: kAppPrimaryColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: kAppPrimaryColor.withValues(alpha: 0.4),
                      width: 0.5,
                    ),
                  ),
                  child: MyText(
                    text: "Coming Soon",
                    size: 8,
                    weight: FontWeight.w600,
                    color: kAppPrimaryColor,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: 12),
          isLoading
              ? SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: kAppPrimaryColor,
                  ),
                )
              : MyText(
                  text: amount,
                  size: 16,
                  weight: FontWeight.w500,
                  fontFamily: "SFPRODISPLAY",
                ),
          SizedBox(height: 4),
          MyText(
            text: subtitle,
            size: 12,
            weight: FontWeight.w400,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem({
    required String name,
    required String date,
    required String amount,
    String? subtitle,
    required bool isPositive,
    String? txHash,
  }) {
    return InkWell(
      onTap: () {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => TransactionDetailScreen(
        //       orderId: "CT2601070555236184",  // Example order ID for time being
        //       transaction: transaction,
        //     ),
        //   ),
        // );
      },
      child: Padding(
        padding: EdgeInsets.only(bottom: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: name,
                  size: 16,
                  weight: FontWeight.w500,
                  color: kWhiteColor,
                  fontFamily: "SFPRODISPLAY",
                ),
                SizedBox(height: 4),
                MyText(
                  text: date,
                  size: 12,
                  color: kAppGreyColor,
                  fontFamily: "SFPRODISPLAY",
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                MyText(
                  text: amount,
                  size: 16,
                  weight: FontWeight.w600,
                  fontFamily: "SFPRODISPLAY",
                  color: isPositive ? kAppGreenColor : kAppRedColor,
                ),
                if (subtitle != null) ...[
                  SizedBox(height: 4),
                  MyText(
                    text: subtitle,
                    fontFamily: "SFPRODISPLAY",
                    size: 12,
                    color: kAppGreyColor,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('EEEE, dd MMM yy').format(date);
    } catch (e) {
      return dateString;
    }
  }
}
