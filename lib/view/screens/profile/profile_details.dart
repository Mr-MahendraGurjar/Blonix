import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/providers/verification_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/screens/verification/verification_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';

class ProfileDetails extends ConsumerStatefulWidget {
  const ProfileDetails({super.key});

  @override
  ConsumerState<ProfileDetails> createState() => _ProfileDetailsState();
}

class _ProfileDetailsState extends ConsumerState<ProfileDetails> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Fetch status if needed, though Profile might have already fetched it.
      // Fetching again ensures freshness.
      ref
          .read(verificationProvider.notifier)
          .fetchVerificationStatusForProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final userProfile = authState.userProfile;
    final verificationState = ref.watch(verificationProvider);
    final verificationStatus = verificationState.verificationStatus ?? '';

    String statusText = "Required";
    Color statusColor = kAppPrimaryColor;
    Color statusBgColor = kAppPrimaryColor.withValues(alpha: 0.2);

    if (verificationStatus.toUpperCase().contains('NOT_SUBMITTED')) {
      statusText = "Required";
      statusColor = kAppPrimaryColor;
      statusBgColor = kAppPrimaryColor.withValues(alpha: 0.2);
    } else if (verificationStatus.toUpperCase().contains('SUCCESS') ||
        verificationStatus.toUpperCase().contains('APPROVED')) {
      statusText = "Verified";
      statusColor = Colors.green;
      statusBgColor = Colors.green.withValues(alpha: 0.2);
    } else if (verificationStatus.toUpperCase().contains('PENDING') ||
        verificationStatus.toUpperCase().contains('IN_PROGRESS') ||
        verificationStatus.toUpperCase().contains('UNDER_REVIEW')) {
      statusText = "In Progress";
      statusColor = Color(0xFFD482FF);
      statusBgColor = Color(0xFF6B4EFF).withValues(alpha: 0.2);
    } else if (verificationStatus == 'ERROR') {
      statusText = "-";
      statusColor = kAppGreyColor;
      statusBgColor = kAppGreyColor.withValues(alpha: 0.2);
    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kAppBGColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
        ),
        title: MyText(text: "Profile", size: 15, weight: FontWeight.w500),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    // Profile Image
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(60),
                          child: CommonImageView(
                            imagePath: Assets.imagesProfile,
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: kAppPrimaryColor,
                              shape: BoxShape.circle,
                              border: Border.all(color: kAppBGColor, width: 2),
                            ),
                            child: Icon(
                              Icons.edit,
                              color: Colors.white,
                              size: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    MyText(
                      text: userProfile?['email'] ?? 'Loading...',
                      size: 14,
                      color: kAppGreyColor,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    SizedBox(height: 30),

                    // UID Section
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: kLightBlockColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: "UID",
                            size: 14,
                            weight: FontWeight.w600,
                            fontFamily: "SFPRODISPLAY",
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (userProfile?['uniqueId'] != null) {
                                    Clipboard.setData(
                                      ClipboardData(
                                        text: userProfile!['uniqueId'],
                                      ),
                                    );
                                    CustomSnackBar.showSuccess(
                                      context,
                                      message: 'UID copied to clipboard',
                                    );
                                  }
                                },
                                child: Row(
                                  children: [
                                    MyText(
                                      text: userProfile?['uniqueId'] ?? '',
                                      size: 14,
                                      color: kAppGreyColor,
                                      fontFamily: "SFPRODISPLAY",
                                    ),
                                    SizedBox(width: 10),
                                    Icon(
                                      Icons.copy,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16),

                    // Identity Verification Section
                    GestureDetector(
                      onTap: () async {
                        if (verificationStatus == 'ERROR') return;

                        await showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (context) => VerificationBottomSheet(),
                        );
                        ref
                            .read(verificationProvider.notifier)
                            .fetchVerificationStatusForProfile();
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: kLightBlockColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyText(
                              text: "Account Verification",
                              size: 14,
                              weight: FontWeight.w600,
                              fontFamily: "SFPRODISPLAY",
                            ),
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: statusBgColor,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: statusColor,
                                      width: 1,
                                    ),
                                  ),
                                  child: verificationState.isLoading
                                      ? Shimmer.fromColors(
                                          baseColor: statusColor.withValues(
                                            alpha: 0.4,
                                          ),
                                          highlightColor: statusColor
                                              .withValues(alpha: 0.1),
                                          child: Container(
                                            width: 60,
                                            height: 10,
                                            color: Colors.white,
                                          ),
                                        )
                                      : MyText(
                                          text: statusText,
                                          size: 10,
                                          color: statusColor,
                                          weight: FontWeight.w500,
                                        ),
                                ),
                                SizedBox(width: 10),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                  size: 14,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (authState.isLoading || verificationState.isLoading)
              Container(
                color: Colors.black.withValues(alpha: 0.5),
                child: Center(
                  child: LottieBuilder.asset(
                    'assets/lottie/loading_animation.json',
                    width: 150,
                    height: 150,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
