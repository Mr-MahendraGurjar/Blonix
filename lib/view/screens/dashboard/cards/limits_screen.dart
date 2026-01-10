import 'package:blonix/data/repository/card_repository.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

class LimitsScreen extends ConsumerStatefulWidget {
  final String cardId;
  const LimitsScreen({super.key, required this.cardId});

  @override
  ConsumerState<LimitsScreen> createState() => _LimitsScreenState();
}

class _LimitsScreenState extends ConsumerState<LimitsScreen> {
  bool _isLoading = true;
  String? _error;
  Map<String, dynamic>? _limits;

  @override
  void initState() {
    super.initState();
    _fetchLimits();
  }

  Future<void> _fetchLimits() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token != null) {
        final response = await CardRepository().getCardLimitList(
          token: token,
          cardId: widget.cardId,
        );
        if (response['status'] == 'success') {
          final List dataList = response['data']['data'] ?? [];
          if (dataList.isNotEmpty) {
            setState(() {
              _limits = dataList[0];
              _isLoading = false;
            });
          } else {
            setState(() {
              _isLoading = false;
            });
          }
        } else {
          setState(() {
            _error = response['message'] ?? context.t.limits.failed_to_load;
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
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
          text: t.limits.title,
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
          fontFamily: "SFPRODISPLAY",
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? _buildLoadingState()
          : _error != null
          ? Center(
              child: MyText(
                text: _error!,
                color: Colors.red,
                fontFamily: "SFPRODISPLAY",
              ),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Header: Non-ATM Transactions
                  Row(
                    children: [
                      MyText(
                        text: t.limits.non_atm,
                        size: 16,
                        weight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.credit_card,
                        color: Colors.white,
                        size: 24,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Limits Container
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1C1E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        _buildLimitRow(
                          context,
                          label: t.limits.per_transaction,
                          value: "${_limits?['tradeQuotaAmt'] ?? '0'} USD",
                        ),
                        const SizedBox(height: 24),
                        _buildLimitRow(
                          context,
                          label: t.limits.daily,
                          value: "${_limits?['dayQuotaAmt'] ?? '0'} USD",
                        ),
                        const SizedBox(height: 24),
                        _buildLimitRow(
                          context,
                          label: t.limits.monthly,
                          value: "${_limits?['monthQuotaAmt'] ?? '0'} USD",
                        ),
                        if (_limits?['yearQuotaAmt'] != null) ...[
                          const SizedBox(height: 24),
                          _buildLimitRow(
                            context,
                            label: context.t.limits.yearly_limit,
                            value: "${_limits?['yearQuotaAmt'] ?? '0'} USD",
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
    );
  }

  Widget _buildLoadingState() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Shimmer.fromColors(
        baseColor: const Color(0xFF1C1C1E),
        highlightColor: const Color(0xFF2C2C2E),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              height: 24,
              width: 150,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLimitRow(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyText(
          text: label,
          size: 14,
          color: Colors.white70,
          fontFamily: "SFPRODISPLAY",
        ),
        Row(
          children: [
            MyText(
              text: value,
              size: 16,
              weight: FontWeight.bold,
              color: Colors.white,
              fontFamily: "SFPRODISPLAY",
            ),
          ],
        ),
      ],
    );
  }
}
