import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/constant/card_constant.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/providers/mpin_provider.dart';
import 'package:blonix/view/screens/auth/enter_mpin_screen.dart';
import 'package:blonix/view/screens/auth/mpin_screen.dart';
import 'package:blonix/view/screens/dashboard/cards/top_up_screen.dart';
import 'package:blonix/view/screens/dashboard/cards/card_detail_screen.dart';
import 'package:blonix/view/screens/dashboard/cards/card_settings_screen.dart';
import 'package:blonix/view/screens/dashboard/cards/transaction_detail_screen.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/screens/dashboard/cards/card_action_popup.dart';
import 'package:blonix/view/screens/dashboard/apply_card/apply_card.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:blonix/i18n/strings.g.dart';

class CardsScreen extends ConsumerStatefulWidget {
  final List<dynamic> cardList;
  final String? highlightCardId;
  final VoidCallback? onCardSelected;

  const CardsScreen({
    super.key,
    required this.cardList,
    this.highlightCardId,
    this.onCardSelected,
  });

  @override
  ConsumerState<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends ConsumerState<CardsScreen> {
  final PageController _pageController = PageController();
  final ScrollController _scrollController = ScrollController();
  int _currentIndex = 0;

  // Filter cards: Only show physical cards if cardStatus == 4
  // Virtual cards are shown regardless of status
  List<dynamic> get _filteredCardList {
    return widget.cardList.where((card) {
      final cardStatus = card['cardStatus'];

      // Show virtual cards with any status
      if (CardConstant.isVirtualCard(card)) {
        return true;
      }

      // Only show physical cards if cardStatus is 4
      if (CardConstant.isPhysicalCard(card)) {
        return cardStatus == 4;
      }

      // Show other card types by default
      return true;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    if (widget.highlightCardId != null) {
      final index = _filteredCardList.indexWhere(
        (card) => card['cardId'] == widget.highlightCardId,
      );
      if (index != -1) {
        _currentIndex = index;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_pageController.hasClients) {
            _pageController.jumpToPage(index);
            widget.onCardSelected?.call();
          }
        });
      }
    }

    // Load transactions for the initial card
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadTransactionsForCurrentCard();
    });
  }

  void _loadTransactionsForCurrentCard() {
    if (_filteredCardList.isNotEmpty && _currentIndex < _filteredCardList.length) {
      final currentCard = _filteredCardList[_currentIndex];
      final cardId = currentCard['cardId'];
      if (cardId != null) {
        ref.read(transactionHistoryProvider.notifier).loadTransactions(cardId, refresh: true);
      }
    }
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      // Load more when 200px from bottom
      if (_filteredCardList.isNotEmpty && _currentIndex < _filteredCardList.length) {
        final currentCard = _filteredCardList[_currentIndex];
        final cardId = currentCard['cardId'];
        if (cardId != null) {
          ref.read(transactionHistoryProvider.notifier).loadTransactions(cardId);
        }
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_filteredCardList.isEmpty) {
      return const Scaffold(backgroundColor: Colors.black);
    }

    final currentCard = _filteredCardList[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(),
                    MyText(
                      text: context.t.cards.title,
                      size: 20,
                      weight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => const CardActionPopup(),
                        );
                      },
                      child: const Icon(Icons.add_circle, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C2C2E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        MyText(
                          text:
                              "${CardConstant.isVirtualCard(currentCard) ? context.t.cards.virtual_card : (CardConstant.isPhysicalCard(currentCard) ? context.t.cards.physical_card : context.t.cards.title)} .. ${currentCard['cardNumber']?.toString().length != null && currentCard['cardNumber'].toString().length >= 4 ? currentCard['cardNumber'].toString().substring(currentCard['cardNumber'].toString().length - 4) : (currentCard['cardNumber'] ?? '')}",
                          size: 12,
                          color: Colors.white,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Card Carousel
                Consumer(
                  builder: (context, ref, _) {
                    return SizedBox(
                      height: 220,
                      width: double.infinity,
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: _filteredCardList.length,
                        onPageChanged: (index) {
                          setState(() {
                            _currentIndex = index;
                          });
                          // Load transactions for the new card
                          final newCard = _filteredCardList[index];
                          final cardId = newCard['cardId'];
                          if (cardId != null) {
                            ref
                                .read(transactionHistoryProvider.notifier)
                                .loadTransactions(cardId, refresh: true);
                          }
                        },
                        itemBuilder: (context, index) {
                          final card = _filteredCardList[index];
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  CardConstant.isVirtualCard(card)
                                      ? Assets.physicalCardImg
                                      : Assets.physicalCardImg,
                                ),
                                fit: CardConstant.isVirtualCard(card)
                                    ? BoxFit.contain
                                    : BoxFit.fill,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // You can add overlay content here if needed
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Indicators
                if (_filteredCardList.length > 1)
                  Center(
                    child: SmoothPageIndicator(
                      controller: _pageController,
                      count: _filteredCardList.length,
                      effect: const ExpandingDotsEffect(
                        activeDotColor: Colors.white,
                        dotColor: Colors.grey,
                        dotHeight: 8,
                        dotWidth: 8,
                        expansionFactor: 3,
                        spacing: 8,
                      ),
                    ),
                  ),
                const SizedBox(height: 30),

                // Virtual Card Balance
                _buildVirtualBalance(),

                const SizedBox(height: 24),

                // Action Buttons (Top-up, View, Settings, New Card)
                Consumer(
                  builder: (context, ref, _) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildActionButton(
                          Assets.iconsTopUp,
                          context.t.cards.actions.top_up,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    TopUpScreen(cardData: currentCard),
                              ),
                            ).then((_) {
                              // ignore: unused_result
                              ref.invalidate(cardListProvider);
                            });
                          },
                        ),
                        _buildActionButton(
                          Assets.iconsViewCard,
                          context.t.cards.actions.view,
                          onTap: () =>
                              _handleViewCard(context, ref, currentCard),
                        ),
                        _buildActionButton(
                          Assets.iconsSettingCard,
                          context.t.cards.actions.settings,
                          onTap: () =>
                              _handleSettingsCard(context, ref, currentCard),
                        ),
                        _buildActionButton(
                          Assets.iconsNewCard,
                          context.t.cards.actions.new_card,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ChooseCard(
                                  showBackButton: true,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 32),

                // Transaction History Section
                Consumer(
                  builder: (context, ref, _) {
                    final cardId = currentCard['cardId'];
                    final transactionState = ref.watch(
                      transactionHistoryProvider,
                    );

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Transaction History Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyText(
                              text: context.t.cards.transaction_history,
                              size: 18,
                              weight: FontWeight.w600,
                              color: kWhiteColor,
                              fontFamily: "SFPRODISPLAY",
                            ),
                            Row(
                              children: [
                                MyText(
                                  text: context.t.cards.yearly,
                                  size: 14,
                                  color: kAppGreyColor,
                                  fontFamily: "SFPRODISPLAY",
                                ),
                                const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: kAppGreyColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Transaction List
                        if (transactionState.transactions.isEmpty &&
                            !transactionState.isLoading)
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32.0),
                              child: MyText(
                                text: context.t.cards.no_transactions,
                                size: 14,
                                color: kAppGreyColor,
                                fontFamily: "SFPRODISPLAY",
                              ),
                            ),
                          )
                        else
                          ...transactionState.transactions.map((transaction) {
                            return _buildTransactionItem(transaction);
                          }).toList(),

                        // Loading indicator
                        if (transactionState.isLoading)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            ),
                          ),

                        // Load more button
                        if (transactionState.hasMore &&
                            !transactionState.isLoading)
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: TextButton(
                                onPressed: () {
                                  if (cardId != null) {
                                    ref
                                        .read(
                                          transactionHistoryProvider.notifier,
                                        )
                                        .loadTransactions(cardId);
                                  }
                                },
                                child: MyText(
                                  text: context.t.cards.load_more,
                                  size: 14,
                                  color: Colors.white,
                                  fontFamily: "SFPRODISPLAY",
                                ),
                              ),
                            ),
                          ),

                        const SizedBox(height: 80), // Bottom padding
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleViewCard(
    BuildContext context,
    WidgetRef ref,
    Map<String, dynamic> currentCard,
  ) async {
    // Check if mPIN is enabled
    final mpinNotifier = ref.read(mpinProvider.notifier);
    final pinEnabled = await mpinNotifier.checkPinStatus();

    if (pinEnabled) {
      // Show mPIN verification screen
      final verified = await Navigator.push<bool>(
        context,
        MaterialPageRoute(builder: (context) => const EnterMpinScreen()),
      );

      if (verified == true && context.mounted) {
        // Small delay to ensure the previous screen is fully popped
        await Future.delayed(const Duration(milliseconds: 100));

        if (context.mounted) {
          // Navigate to card detail screen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CardDetailScreen(
                cardId: currentCard['cardId'] ?? '',
                cardData: currentCard,
              ),
            ),
          );
        }
      }
    } else {
      // mPIN not set, show setup screen first
      if (context.mounted) {
        final pinSet = await Navigator.push<bool>(
          context,
          MaterialPageRoute(
            builder: (context) => const MpinScreen(canSkip: false),
          ),
        );

        // If PIN was set successfully, proceed to view card
        if (pinSet == true && context.mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CardDetailScreen(
                cardId: currentCard['cardId'] ?? '',
                cardData: currentCard,
              ),
            ),
          );
        }
      }
    }
  }

  void _showSettingsLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PopScope(
          canPop: false,
          child: Dialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(color: Colors.white),
                  const SizedBox(height: 16),
                  MyText(
                    text: context.t.profile.loading,
                    size: 14,
                    color: Colors.white,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleSettingsCard(
    BuildContext context,
    WidgetRef ref,
    Map<String, dynamic> currentCard,
  ) async {
    _showSettingsLoadingDialog(context);

    // Check if mPIN is enabled (API call)
    final mpinNotifier = ref.read(mpinProvider.notifier);
    final pinEnabled = await mpinNotifier.checkPinStatus();

    if (context.mounted) {
      Navigator.of(context).pop(); // Dismiss loader
    }

    if (pinEnabled) {
      // Show mPIN verification screen
      final verified = await Navigator.push<bool>(
        context,
        MaterialPageRoute(builder: (context) => const EnterMpinScreen()),
      );

      if (verified == true && context.mounted) {
        // Small delay to ensure the previous screen is fully popped
        await Future.delayed(const Duration(milliseconds: 100));

        if (context.mounted) {
          // Navigate to card settings screen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CardSettingsScreen(cardData: currentCard),
            ),
          ).then((_) {
            // ignore: unused_result
            ref.invalidate(cardListProvider);
          });
        }
      }
    } else {
      // mPIN not set, show setup screen first
      if (context.mounted) {
        final pinSet = await Navigator.push<bool>(
          context,
          MaterialPageRoute(
            builder: (context) => const MpinScreen(canSkip: false),
          ),
        );

        // If PIN was set successfully, proceed to settings
        if (pinSet == true && context.mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CardSettingsScreen(cardData: currentCard),
            ),
          ).then((_) {
            // ignore: unused_result
            ref.invalidate(cardListProvider);
          });
        }
      }
    }
  }

  Widget _buildActionButton(
    String iconPath,
    String label, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2E), // Dark grey
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: CommonImageView(svgPath: iconPath),
            ),
          ),
          const SizedBox(height: 8),
          MyText(
            text: label,
            size: 12,
            color: Colors.white,
            fontFamily: "SFPRODISPLAY",
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(Map<String, dynamic> transaction) {
    final merchantName = transaction['merchantName'] ?? 'Unknown';
    final merchantCity = transaction['merchantCity'] ?? '';
    final eventType = transaction['eventType'] ?? '';
    final status = transaction['status'] ?? 0;
    final principalCurrency = transaction['principalCurrency'] ?? 'USD';
    // Use finalPrice directly from API response
    final displayAmount = (transaction['finalPrice'] ?? 0).toDouble();
    final createTime = transaction['createTime'] ?? '';
    final merchantCountry = transaction['merchantCountry'] ?? '';
    final refund = transaction['refund'] ?? 0;
    final orderId = transaction['orderId'] ?? '';

    // Format date
    String formattedDate = '';
    if (createTime.isNotEmpty) {
      try {
        final date = DateTime.parse(createTime.replaceAll(' ', 'T'));
        formattedDate =
            "${_getDayOfWeek(date.weekday)}, ${date.day} ${_getMonth(date.month)} ${date.year.toString().substring(2)}";
      } catch (e) {
        formattedDate = createTime;
      }
    }

    // Determine transaction type and status
    // status: 1 = Authorization (pending), 2 = Completed (can be success or failed), 3+ = Failed
    // If status is 2, check if there's a refund to determine if it failed
    final isSuccess = status == 2 && (refund == null || refund == 0);
    final isFailed =
        status >= 3 || (status == 2 && refund != null && refund > 0);
    final statusText = _getStatusText(status, eventType, refund);

    // Format amount - show negative for completed successful transactions
    // Use finalPrice from API
    final amount = displayAmount.toStringAsFixed(2);
    final formattedAmount = isSuccess
        ? "- $amount"
        : (isFailed ? "$amount" : "$amount");

    return InkWell(
      onTap: () {
        if (orderId.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TransactionDetailScreen(
                orderId: orderId,
                transaction: transaction,
              ),
            ),
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: merchantName,
                    size: 16,
                    weight: FontWeight.w500,
                    color: kWhiteColor,
                    fontFamily: "SFPRODISPLAY",
                  ),
                  const SizedBox(height: 4),
                  MyText(
                    text: formattedDate,
                    size: 12,
                    color: kAppGreyColor,
                    fontFamily: "SFPRODISPLAY",
                  ),
                  if (merchantCity.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    MyText(
                      text: "$merchantCity, $merchantCountry",
                      size: 10,
                      color: kAppGreyColor,
                      fontFamily: "SFPRODISPLAY",
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                MyText(
                  text: "$formattedAmount $principalCurrency",
                  size: 16,
                  weight: FontWeight.w600,
                  color: isSuccess
                      ? const Color(0xFFE74C3C) // Red for successful charge
                      : isFailed
                      ? const Color(0xFF888888) // Gray for failed
                      : const Color(0xFFFFA500),
                  // Orange for pending
                  fontFamily: "SFPRODISPLAY",
                ),
                const SizedBox(height: 4),
                MyText(
                  text: statusText,
                  size: 12,
                  color: kAppGreyColor,
                  fontFamily: "SFPRODISPLAY",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getDayOfWeek(int day) {
    final days = [
      context.t.cards.days.monday,
      context.t.cards.days.tuesday,
      context.t.cards.days.wednesday,
      context.t.cards.days.thursday,
      context.t.cards.days.friday,
      context.t.cards.days.saturday,
      context.t.cards.days.sunday,
    ];
    return days[day - 1];
  }

  String _getMonth(int month) {
    final months = [
      context.t.cards.months.jan,
      context.t.cards.months.feb,
      context.t.cards.months.mar,
      context.t.cards.months.apr,
      context.t.cards.months.may,
      context.t.cards.months.jun,
      context.t.cards.months.jul,
      context.t.cards.months.aug,
      context.t.cards.months.sep,
      context.t.cards.months.oct,
      context.t.cards.months.nov,
      context.t.cards.months.dec,
    ];
    return months[month - 1];
  }

  String _getStatusText(int status, String eventType, dynamic refund) {
    if (status == 1) {
      return context.t.cards.transaction_status.authorization; // Pending
    } else if (status == 2) {
      // Status 2 can be success or failed
      if (refund != null && refund > 0) {
        return context.t.cards.transaction_status.refunded;
      }
      return context.t.cards.transaction_status.completed; // Success
    } else if (status == 3) {
      return context.t.cards.transaction_status.failed;
    }
    return eventType;
  }

  bool _isBalanceVisible = true;

  String _formatBalance(dynamic balance) {
    if (balance == null) return "0.00";
    final numBalance = balance is num
        ? balance
        : double.tryParse(balance.toString()) ?? 0;
    return numBalance
        .toStringAsFixed(2)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }

  Widget _buildBalanceText(dynamic balance) {
    final formattedBalance = _formatBalance(balance);
    final parts = formattedBalance.split('.');
    final integerPart = parts.isNotEmpty ? parts[0] : '0';
    final decimalPart = parts.length > 1 ? parts[1] : '00';

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: integerPart,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              fontFamily: "SFPRODISPLAY",
            ),
          ),
          TextSpan(
            text: '.$decimalPart',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Color(0xff9493AC),
              fontFamily: "SFPRODISPLAY",
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVirtualBalance() {
    final currentCard = _filteredCardList[_currentIndex];
    final cardBalance = currentCard['cardBalance'] ?? 0;
    final cardCurrency = currentCard['cardCurrency'] ?? 'USD';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          MyText(
            text: context.t.cards.card_balance,
            size: 10,
            color: Color(0xff9493AC),
            fontFamily: "SFPRODISPLAY",
            weight: FontWeight.w600,
            letterSpacing: 0.5,
          ),

          Spacer(),
          _isBalanceVisible
              ? _buildBalanceText(cardBalance)
              : MyText(
                  text: "••••••••",
                  size: 24,
                  weight: FontWeight.w600,
                  color: Colors.white,
                  fontFamily: "SFPRODISPLAY",
                ),
          const SizedBox(width: 6),
          if (_isBalanceVisible)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: MyText(
                text: cardCurrency,
                size: 14,
                color: Colors.grey,
                weight: FontWeight.w600,
                fontFamily: "SFPRODISPLAY",
              ),
            ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () => setState(() => _isBalanceVisible = !_isBalanceVisible),
            child: Icon(
              _isBalanceVisible
                  ? Icons.remove_red_eye_outlined
                  : Icons.visibility_off_outlined,
              color: Color(0xff9493AC),
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
