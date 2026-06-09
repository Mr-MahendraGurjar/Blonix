import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/providers/verification_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/screens/profile/security/change_email.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/screens/verification/verification_bottom_sheet.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:lottie/lottie.dart';
import 'package:image_picker/image_picker.dart';

class ProfileDetails extends ConsumerStatefulWidget {
  const ProfileDetails({super.key});

  @override
  ConsumerState<ProfileDetails> createState() => _ProfileDetailsState();
}

class _ProfileDetailsState extends ConsumerState<ProfileDetails> {
  bool _isEditingNickname = false;
  late TextEditingController _nicknameController;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        imageQuality: 50, // Compress image quality to 50%
        maxWidth: 800, // Limit width to 800px
        maxHeight: 800, // Limit height to 800px
      );
      if (image != null) {
        if (mounted) {
          await ref
              .read(authProvider.notifier)
              .updateProfilePicture(context, image.path);
        }
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.showError(
          context,
          message: '${t.common.failed_to_pick_image}: $e',
        );
      }
    }
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(
        0xFF1E1E1E,
      ), // Dark theme color or use kLightBlockColor if defined
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library, color: Colors.white),
                title: MyText(text: t.common.gallery, color: Colors.white),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera, color: Colors.white),
                title: MyText(text: t.common.camera, color: Colors.white),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _nicknameController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Fetch status if needed, though Profile might have already fetched it.
      // Fetching again ensures freshness.
      ref
          .read(verificationProvider.notifier)
          .fetchVerificationStatusForProfile();
    });
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  String _obscureEmail(String email) {
    if (email.isEmpty || !email.contains('@')) return email;
    final parts = email.split('@');
    final name = parts[0];
    final domain = parts[1];
    if (name.length <= 2) return email;
    return '${name.substring(0, 2)}******@$domain';
  }

  void _handleNicknameUpdate(BuildContext context) {
    if (_nicknameController.text.trim().isEmpty) return;
    ref
        .read(authProvider.notifier)
        .updateNickname(context, _nicknameController.text.trim())
        .then((success) {
          if (success) {
            setState(() {
              _isEditingNickname = false;
            });
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final userProfile = authState.userProfile;
    final verificationState = ref.watch(verificationProvider);
    final verificationStatus = verificationState.verificationStatus ?? '';
    final normalizedVerificationStatus = verificationStatus.toUpperCase();

    // Update controller text only when not editing to keep sync with profile
    if (!_isEditingNickname && userProfile != null) {
      _nicknameController.text = userProfile['nickname'] ?? '';
    }

    final kycStatusName = verificationState.kycStatusName?.trim();
    final statusText = kycStatusName != null && kycStatusName.isNotEmpty
        ? kycStatusName
        : '-';
    Color statusColor = kAppGreyColor;
    Color statusBgColor = kAppGreyColor.withValues(alpha: 0.2);

    if (normalizedVerificationStatus.contains('NOT_SUBMITTED')) {
      statusColor = kAppPrimaryColor;
      statusBgColor = kAppPrimaryColor.withValues(alpha: 0.2);
    } else if (normalizedVerificationStatus.contains('SUCCESS') ||
        normalizedVerificationStatus.contains('APPROVED')) {
      statusColor = Colors.green;
      statusBgColor = Colors.green.withValues(alpha: 0.2);
    } else if (normalizedVerificationStatus.contains('PENDING') ||
        normalizedVerificationStatus.contains('IN_PROGRESS') ||
        normalizedVerificationStatus.contains('UNDER_REVIEW')) {
      statusColor = Color(0xFFD482FF);
      statusBgColor = Color(0xFF6B4EFF).withValues(alpha: 0.2);
    } else if (normalizedVerificationStatus.contains('REJECTED')) {
      statusColor = Colors.red;
      statusBgColor = Colors.red.withValues(alpha: 0.2);
    }

    final profilePic = userProfile?['profilePic']?.toString().trim();
    final hasProfilePic = profilePic != null && profilePic.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.black, // Explicit black background
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white, size: 16),
        ),
        title: MyText(
          text: context.t.profile.profile,
          size: 16,
          weight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    // Profile Image
                    GestureDetector(
                      onTap: _showImagePickerOptions,
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: hasProfilePic
                                ? CommonImageView(
                                    url: profilePic,
                                    height: 100,
                                    width: 100,
                                    fit: BoxFit.cover,
                                  )
                                : Container(
                                    height: 100,
                                    width: 100,
                                    color: kLightBlockColor,
                                    alignment: Alignment.center,
                                    child: Icon(
                                      Icons.person,
                                      size: 50,
                                      color: kAppGreyColor,
                                    ),
                                  ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.edit,
                                color: Colors.black,
                                size: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChangeEmail(),
                          ),
                        );
                      },
                      child: MyText(
                        text: _obscureEmail(userProfile?['email'] ?? ''),
                        size: 14,
                        color: kAppGreyColor,
                      ),
                    ),
                    SizedBox(height: 30),

                    // UID Section
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFF121212), // Slightly lighter than black
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: context.t.profile.uid,
                            size: 14,
                            weight: FontWeight.w600,
                            color: Colors.white,
                          ),
                          Row(
                            children: [
                              MyText(
                                text: userProfile?['uniqueId'] ?? '',
                                size: 14,
                                color: kAppGreyColor,
                              ),
                              SizedBox(width: 10),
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
                                      message: t.profile.uid_copied,
                                    );
                                  }
                                },
                                child: Container(
                                  padding: EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: kWhiteColor,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Icon(
                                    Icons.copy,
                                    color: Colors.black,
                                    size: 12,
                                  ), // White square with black icon or similar
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16),

                    // Set Nickname Section
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xFF121212),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              MyText(
                                text: context.t.profile.set_nickname,
                                size: 14,
                                weight: FontWeight.w600,
                                color: Colors.white,
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _isEditingNickname = !_isEditingNickname;
                                  });
                                },
                                child: Row(
                                  children: [
                                    MyText(
                                      text:
                                          (userProfile?['nickname'] != null &&
                                              userProfile!['nickname']
                                                  .toString()
                                                  .isNotEmpty)
                                          ? userProfile['nickname']
                                          : t.profile.no_nickname,
                                      size: 12,
                                      color: kAppGreyColor,
                                    ),
                                    SizedBox(width: 8),
                                    Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          if (_isEditingNickname) ...[
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                MyText(
                                  text: context.t.profile.set_nickname,
                                  size: 12,
                                  color: kAppGreyColor,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _isEditingNickname = false;
                                    });
                                  },
                                  child: Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.5),
                                ),
                              ),
                              child: TextField(
                                controller: _nicknameController,
                                style: TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  border: InputBorder.none,
                                  hintText: context.t.profile.enter_nickname,
                                  hintStyle: TextStyle(color: kAppGreyColor),
                                ),
                                onSubmitted: (_) =>
                                    _handleNicknameUpdate(context),
                              ),
                            ),
                          ],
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
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xFF121212),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyText(
                              text: context.t.profile.identity_verification,
                              size: 14,
                              weight: FontWeight.w600,
                              color: Colors.white,
                            ),
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: statusBgColor,
                                    borderRadius: BorderRadius.circular(20),
                                    // Removed border to match "Approved" pill style usually
                                  ),
                                  child: verificationState.isLoading
                                      ? SizedBox(
                                          width: 50,
                                          height: 10,
                                          child: LinearProgressIndicator(
                                            color: statusColor,
                                          ),
                                        )
                                      : MyText(
                                          text: statusText,
                                          size: 10,
                                          color: statusColor,
                                          weight: FontWeight.w600,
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
