import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/screens/bottom_bar/bottom_bar.dart';
import 'package:blonix/view/screens/hub/community_screen.dart';
import 'package:blonix/view/screens/profile/profile_details.dart';
import 'package:blonix/view/screens/profile/support_center_screen.dart';
import 'package:blonix/providers/verification_provider.dart';
import 'package:blonix/view/screens/profile/security/security.dart';
import 'package:blonix/view/screens/profile/setting_screen.dart';
import 'package:blonix/view/screens/verification/verification_bottom_sheet.dart';
import 'package:blonix/view/widgets/common_share_screen.dart';
import 'package:blonix/view/widgets/custom_menu_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shimmer/shimmer.dart';

import '../../../generated/assets.dart';
import '../../widgets/common_image.dart';
import '../../widgets/my_text_widget.dart';
import '../../../i18n/strings.g.dart';
import 'webview_screen.dart';

/// URLs for legal pages (opened in-app WebView).
const String _termsAndConditionsUrl = 'https://www.blonix.io/terms-and-conditions';
const String _privacyPolicyUrl = 'https://www.blonix.io/privacy-policy';

class Profile extends ConsumerStatefulWidget {
  const Profile({super.key});

  @override
  ConsumerState<Profile> createState() => _ProfileState();
}

class _ProfileState extends ConsumerState<Profile> {
  String? _appVersion;

  @override
  void initState() {
    super.initState();
    _loadAppVersion();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(authProvider.notifier).fetchProfile(context);
      ref
          .read(verificationProvider.notifier)
          .fetchVerificationStatusForProfile();
    });
  }

  Future<void> _loadAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _appVersion = 'v ${packageInfo.version}+${packageInfo.buildNumber}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Watch verification status
    final verificationState = ref.watch(verificationProvider);
    final verificationStatus = verificationState.verificationStatus ?? '';
    final isLoading = verificationState.isLoading;

    String statusText = t.apply_card.required;
    Color statusColor = kAppPrimaryColor;
    Color statusBgColor = kAppPrimaryColor.withValues(alpha: 0.2);

    if (verificationStatus.toUpperCase().contains('NOT_SUBMITTED')) {
      statusText = t.apply_card.required;
      statusColor = kAppPrimaryColor;
      statusBgColor = kAppPrimaryColor.withValues(alpha: 0.2);
    } else if (verificationStatus.toUpperCase().contains('SUCCESS') ||
        verificationStatus.toUpperCase().contains('APPROVED')) {
      statusText = t.verification.steps.verified;
      statusColor = Colors.green;
      statusBgColor = Colors.green.withValues(alpha: 0.2);
    } else if (verificationStatus.toUpperCase().contains('PENDING') ||
        verificationStatus.toUpperCase().contains('IN_PROGRESS') ||
        verificationStatus.toUpperCase().contains('UNDER_REVIEW')) {
      statusText = t.verification.steps.in_progress;
      statusColor = Color(0xFFD482FF);
      statusBgColor = Color(0xFF6B4EFF).withValues(alpha: 0.2);
    } else if (verificationStatus.toUpperCase().contains('REJECTED')) {
      statusText = t.verification.steps.rejected;
      statusColor = Colors.red;
      statusBgColor = Colors.red.withValues(alpha: 0.2);
    } else if (verificationStatus == 'ERROR') {
      statusText = "-";
      statusColor = kAppGreyColor;
      statusBgColor = kAppGreyColor.withValues(alpha: 0.2);
    }

    final profilePic = ref.watch(authProvider).userProfile?['profilePic']?.toString().trim();
    final hasProfilePic = profilePic != null && profilePic.isNotEmpty;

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
        title: MyText(text: t.profile.title, size: 15, weight: FontWeight.w500),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Header
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ProfileDetails(),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(60),
                                child: hasProfilePic
                                    ? CommonImageView(
                                        url: profilePic,
                                        height: 80,
                                        width: 80,
                                        fit: BoxFit.cover,
                                      )
                                    : Container(
                                        height: 80,
                                        width: 80,
                                        color: kLightBlockColor,
                                        alignment: Alignment.center,
                                        child: Icon(
                                          Icons.person,
                                          size: 40,
                                          color: kAppGreyColor,
                                        ),
                                      ),
                              ),
                              SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText(
                                      text:
                                          ref
                                              .watch(authProvider)
                                              .userProfile?['email'] ??
                                          t.profile.loading,
                                      size: 16,
                                      weight: FontWeight.w700,
                                      fontFamily: "SFPRODISPLAY",
                                    ),
                                    SizedBox(height: 4),
                                    MyText(
                                      text:
                                          "${t.profile.uid_label} ${ref.watch(authProvider).userProfile?['uniqueId'] ?? '...'}",
                                      size: 11,
                                      color: kAppGreyColor,
                                      fontFamily: "SFPRODISPLAY",
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 16),

                    // Referral Card
                    Container(
                      height: 56,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: AssetImage(Assets.imagesGlass),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        child: InkWell(
                          onTap: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const BottomNavBar(currentIndex: 2),
                              ),
                              (route) => false,
                            );
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      MyText(
                                        text: t.profile.referral.title,
                                        size: 11,
                                        weight: FontWeight.w600,
                                        fontFamily: "SFPRODISPLAY",
                                      ),
                                      SizedBox(height: 4),
                                      MyText(
                                        text: t.profile.referral.subtitle,
                                        size: 10,
                                        color: kAppGreyColor,
                                        maxLines: 2,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 12),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withValues(
                                          alpha: 0.3,
                                        ),
                                        blurRadius: 8,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: MyText(
                                    text: t.buttons.go_referral,
                                    size: 10,
                                    weight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 24),

                    // Identity Verification
                    Container(
                      decoration: BoxDecoration(
                        color: kLightBlockColor,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: kAppTextColor.withValues(alpha: 0.1),
                        ),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: isLoading
                              ? null
                              : () async {
                            if (verificationStatus == 'ERROR') return;

                            // Only allow opening if not verified, or allow anyway to see status?
                            // Usually allow to see status.
                            await showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              builder: (context) => VerificationBottomSheet(),
                            );
                            // Refresh status on close
                            ref
                                .read(verificationProvider.notifier)
                                .fetchVerificationStatusForProfile();
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            height: 56,
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.verified_user_outlined,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                SizedBox(width: 16),
                                Expanded(
                                  child: MyText(
                                    text: context.t.verification.title,
                                    size: 14,
                                    weight: FontWeight.w600,
                                    fontFamily: "SFPRODISPLAY",
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: statusBgColor,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: isLoading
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
                                          weight: FontWeight.w600,
                                        ),
                                ),
                                SizedBox(width: 12),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                  size: 14,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 24),
                    // Security Settings
                    MyText(
                      text: t.profile.security.header,
                      size: 16,
                      weight: FontWeight.w700,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    SizedBox(height: 12),

                    CustomMenuListItem(
                      icon: Assets.iconsSecurity,
                      title: t.profile.security.title,
                      trailing: t.profile.security.status,
                      trailingColor: Color(0xFFFFC919),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Security(),
                          ),
                        );
                      },
                    ),
                 

                    SizedBox(height: 24),

                    // commented out Payment Settings for time being
                    // MyText(
                    //   text: t.profile.payment.header,
                    //   size: 16,
                    //   weight: FontWeight.w700,
                    //   fontFamily: "SFPRODISPLAY",
                    // ),
                    // SizedBox(height: 12),
                    // Divider(color: kAppTextColor.withValues(alpha: 0.17)),
                    // CustomMenuListItem(
                    //   icon: Assets.iconsPayment,
                    //   title: t.profile.payment.priority,
                    // ),
                    // CustomMenuListItem(
                    //   icon: Assets.iconsAccount,
                    //   title: t.profile.payment.account_priority,
                    // ),
                    // CustomMenuListItem(
                    //   icon: Assets.iconsLowBalance,
                    //   title: t.profile.payment.low_balance,
                    // ),

                    // SizedBox(height: 24),

                    // General
                    MyText(
                      text: t.profile.general.header,
                      size: 18,
                      weight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    SizedBox(height: 12),

                    CustomMenuListItem(
                      icon: Assets.iconsSettingIc,
                      title: t.profile.general.settings,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SettingScreen(),
                          ),
                        );
                      },
                    ),
                    CustomMenuListItem(
                      icon: Assets.iconsCenter,
                      title: t.profile.general.support,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const SupportCenterScreen(),
                          ),
                        );
                      },
                    ),
                    CustomMenuListItem(
                      icon: Assets.iconsCommunity,
                      title: t.profile.general.community,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CommunityScreen(),
                          ),
                        );
                      },
                    ),
                    CustomMenuListItem(
                      icon: Assets.iconsShare,
                      title: t.profile.general.share,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CommonShareScreen(),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 12),
                    Divider(color: kAppTextColor.withValues(alpha: 0.17)),
                    SizedBox(height: 12),
                    CustomMenuListItem(
                      icon: Assets.iconsAbout,
                      title: t.profile.general.about,
                      trailing: _appVersion ?? '-',
                      trailingColor: Colors.grey.shade400,
                    ),
                    CustomMenuListItem(
                      icon: Assets.iconsRefRules1,
                      title: 'Terms and Conditions',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WebViewScreen(
                              url: _termsAndConditionsUrl,
                              title: 'Terms and Conditions',
                            ),
                          ),
                        );
                      },
                    ),
                    CustomMenuListItem(
                      icon: Assets.cardPrivacyControlIc,
                      title: 'Privacy Policy',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WebViewScreen(
                              url: _privacyPolicyUrl,
                              title: 'Privacy Policy',
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 24),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (dialogContext) => AlertDialog(
                              backgroundColor: kLightBlockColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              title: Text(
                                t.auth.logout_dialog.title,
                                style: TextStyle(color: kAppTextColor),
                              ),
                              content: Text(
                                t.auth.logout_dialog.content,
                                style: TextStyle(color: kAppTextColor),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(dialogContext),
                                  child: Text(
                                    t.buttons.cancel,
                                    style: TextStyle(color: kAppTextColor),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(dialogContext);
                                    ref
                                        .read(authProvider.notifier)
                                        .logout(context);
                                  },
                                  child: Text(
                                    t.buttons.logout,
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          width: double.infinity,
                          height: 56,
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            children: [
                              Icon(Icons.logout, color: Colors.red, size: 20),
                              SizedBox(width: 16),
                              Expanded(
                                child: MyText(
                                  text: t.profile.action.logout,
                                  size: 13,
                                  fontFamily: "SFPRODISPLAY",
                                  color: Colors.red,
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                                size: 14,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 120),
                  ],
                ),
              ),
            ),
            // if (ref.watch(authProvider).isLoading ||
            //     ref.watch(verificationProvider).isLoading)
            //   Container(
            //     color: Colors.black.withValues(alpha: 0.5),
            //     child: Center(
            //       child: LottieBuilder.asset(
            //         'assets/lottie/loading_animation.json',
            //         width: 150,
            //         height: 150,
            //       ),
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }
}
