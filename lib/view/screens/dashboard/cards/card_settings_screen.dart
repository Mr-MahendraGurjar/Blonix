import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/constant/card_constant.dart';
import 'package:blonix/data/repository/card_repository.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/screens/dashboard/cards/card_detail_screen.dart';
import 'package:blonix/view/screens/dashboard/cards/card_pin_screen.dart';
import 'package:blonix/view/screens/dashboard/cards/change_card_name_dialog.dart';
import 'package:blonix/view/screens/dashboard/cards/close_card_screen.dart';
import 'package:blonix/view/screens/dashboard/cards/limits_screen.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CardSettingsScreen extends StatefulWidget {
  final Map<String, dynamic> cardData;

  const CardSettingsScreen({super.key, required this.cardData});

  @override
  State<CardSettingsScreen> createState() => _CardSettingsScreenState();
}

class _CardSettingsScreenState extends State<CardSettingsScreen> {
  bool freezeCard = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    // cardStatus 7 means frozen
    final status = widget.cardData['cardStatus'];
    // Handle both int and string just in case, though API returns int
    if (status != null) {
      if (status.toString() == "7") {
        freezeCard = true;
      } else {
        freezeCard = false;
      }
    } else {
      // Fallback or default
      freezeCard = widget.cardData['freeze'] ?? false;
    }
  }

  Future<void> _toggleFreezeCard(bool value) async {
    setState(() {
      isLoading = true;
    });

    final token = await _getToken();
    if (token == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    try {
      if (value) {
        await CardRepository().freezeCard(
          token: token,
          cardId: widget.cardData['cardId'],
        );
        if (mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: "Card frozen successfully",
          );
        }
      } else {
        await CardRepository().unfreezeCard(
          token: token,
          cardId: widget.cardData['cardId'],
        );
        if (mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: "Card unfrozen successfully",
          );
        }
      }
      setState(() {
        freezeCard = value;
      });
    } catch (e) {
      if (mounted) {
        CustomSnackBar.showError(
          context,
          message: t.apply_card.something_went_wrong,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: MyText(
          text: t.card_settings.title,
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Card Preview
            Container(
              height: 100,
              width: 160,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    widget.cardData['cardCode']?.toString() == CardConstant.virtualCardCodeStr
                        ? Assets.virtualCardImg
                        : Assets.imagesVirtualHorizontalCard,
                  ),
                  fit: widget.cardData['cardCode']?.toString() == CardConstant.virtualCardCodeStr
                      ? BoxFit.contain
                      : BoxFit.fill,
                ),
                borderRadius: BorderRadius.circular(
                  10,
                ), // Slightly smaller radius for smaller card
              ),
            ),
            const SizedBox(height: 16),
            // Card Selector Button
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF2C2C2E),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MyText(
                    text:
                        "${widget.cardData['cardCode']?.toString() == CardConstant.virtualCardCodeStr ? t.card_settings.virtual_card : (widget.cardData['cardCode']?.toString() == CardConstant.physicalCardCodeStr ? t.card_settings.physical_card : "Card")} .. ${widget.cardData['cardNumber']?.toString().length != null && widget.cardData['cardNumber'].toString().length >= 4 ? widget.cardData['cardNumber'].toString().substring(widget.cardData['cardNumber'].toString().length - 4) : ""}",
                    size: 14,
                    color: Colors.white,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // First Group
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _buildSettingItem(
                    iconPath: Assets.cardCvvIcon,
                    title: t.card_settings.card_number_cvv,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CardDetailScreen(
                            cardId: widget.cardData['cardId'] ?? '',
                            cardData: widget.cardData,
                          ),
                        ),
                      );
                    },
                  ),
                  _buildDivider(),
                  if (widget.cardData['cardCode']?.toString() == CardConstant.physicalCardCodeStr) ...[
                    _buildSettingItem(
                      iconPath: Assets.cardPin,
                      title: t.card_settings.pin_atm,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CardPinScreen(
                              cardId: widget.cardData['cardId'] ?? '',
                            ),
                          ),
                        );
                      },
                    ),
                    _buildDivider(),
                  ],
                  _buildSettingItem(
                    iconPath: Assets.freezeCard,
                    title: t.card_settings.freeze_card,
                    isSwitch: true,
                    switchValue: freezeCard,
                    isLoading: isLoading,
                    onSwitchChanged: (val) {
                      _toggleFreezeCard(val);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Second Group
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  // ... (in _CardSettingsScreenState)
                  _buildSettingItem(
                    iconPath: Assets.cardLimit,
                    title: t.card_settings.limit,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LimitsScreen(
                            cardId: widget.cardData['cardId'] ?? '',
                          ),
                        ),
                      );
                    },
                  ),
                  _buildDivider(),
                  _buildSettingItem(
                    iconPath: Assets.edit,
                    title: t.card_settings.change_card_name,
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => ChangeCardNameDialog(
                          currentName:
                              "${widget.cardData['cardCode']?.toString() == CardConstant.virtualCardCodeStr ? t.card_settings.virtual_card : (widget.cardData['cardCode']?.toString() == CardConstant.physicalCardCodeStr ? t.card_settings.physical_card : "Card")} .. ${widget.cardData['cardNumber']?.toString().length != null && widget.cardData['cardNumber'].toString().length >= 4 ? widget.cardData['cardNumber'].toString().substring(widget.cardData['cardNumber'].toString().length - 4) : ""}",
                          onConfirm: (newName) {
                            debugPrint("New Name: $newName");
                          },
                        ),
                      );
                    },
                  ),
                  _buildDivider(),
                  _buildSettingItem(
                    iconPath: Assets.closeCard,
                    title: t.card_settings.close_card,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CloseCardScreen(
                            cardId: widget.cardData['cardId'] ?? '',
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, color: Color(0xFF2C2C2E));
  }

  Widget _buildSettingItem({
    String? iconPath,
    IconData? iconData,
    required String title,
    VoidCallback? onTap,
    bool isSwitch = false,
    bool switchValue = false,
    bool isLoading = false,
    ValueChanged<bool>? onSwitchChanged,
  }) {
    return ListTile(
      onTap: isSwitch ? null : onTap,
      leading:
          iconPath !=
              null // Check if asset exists, for now straightforward logic
          ? SizedBox(
              height: 24,
              width: 24,
              child: CommonImageView(
                svgPath: iconPath,
              ), // This might fail if path is invalid/png, logic needs care.
              // Assets.iconsCard might not exist based on previous read. Assets.bottomCard exists.
              // unique safely: iconsSecurity exists.
            )
          : Icon(iconData, color: Colors.white, size: 24),
      title: MyText(
        text: title,
        size: 15,
        weight: FontWeight.w500,
        color: kAppTextColor,
        fontFamily: "SFPRODISPLAY",
      ),
      trailing: isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: kWhiteColor,
              ),
            )
          : (isSwitch
                ? CupertinoSwitch(
                    value: switchValue,
                    onChanged: onSwitchChanged,
                    activeTrackColor: const Color(0xFF2ECC71),
                  )
                : const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.grey,
                    size: 16,
                  )),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }
}
