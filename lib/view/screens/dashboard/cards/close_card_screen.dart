import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/providers/card_provider.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:blonix/data/repository/card_repository.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CloseCardScreen extends ConsumerStatefulWidget {
  final String cardId;
  const CloseCardScreen({super.key, required this.cardId});

  @override
  ConsumerState<CloseCardScreen> createState() => _CloseCardScreenState();
}

class _CloseCardScreenState extends ConsumerState<CloseCardScreen> {
  bool _isLoading = false;

  Future<void> _destroyCard() async {
    if (_isLoading) return; // Prevent multiple clicks

    setState(() {
      _isLoading = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        throw Exception("Authentication token not found");
      }

      final response = await CardRepository().destroyCard(
        token: token,
        cardId: widget.cardId,
      );

      if (mounted) {
        // Handle response structure: {status: success, message: ..., data: {...}}
        final status = response['status'];
        final message = response['message'] ?? t.close_card.closed_successfully;

        if (status == "success") {
          ref.invalidate(cardListProvider);
          CustomSnackBar.showSuccess(context, message: message);
          Navigator.pop(context); // Pop CloseCardScreen
          if (mounted) {
            Navigator.pop(context); // Pop CardSettingsScreen -> back to Cards tab with bottom nav
          }
        } else {
          throw Exception(message);
        }
      }
    } catch (e) {
      if (mounted) {
        String message = t.apply_card.something_went_wrong;
        if (e is Exception) {
          final msg = e.toString().replaceFirst('Exception: ', '');
          if (msg.isNotEmpty) message = msg;
        }
        CustomSnackBar.showError(context, message: message);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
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
        title: MyText(
          text: t.close_card.title,
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyText(
              text: t.close_card.attention,
              size: 16,
              weight: FontWeight.bold,
              color: Colors.white,
              fontFamily: "SFPRODISPLAY",
            ),
            const SizedBox(height: 16),
            _buildPoint(t.close_card.point_1),
            const SizedBox(height: 4),
            _buildPoint(t.close_card.point_2),
            const SizedBox(height: 4),
            _buildPoint(t.close_card.point_3),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: _isLoading ? () {} : _destroyCard,
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.black,
                          strokeWidth: 2,
                        ),
                      )
                    : MyText(
                        text: t.close_card.confirm,
                        size: 16,
                        weight: FontWeight.w500,
                        color: Colors.black,
                        fontFamily: "SFPRODISPLAY",
                      ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPoint(String text) {
    return MyText(
      text: text,
      size: 14,
      color: Colors.grey,
      fontFamily: "SFPRODISPLAY",
    );
  }
}
