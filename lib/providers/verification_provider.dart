import 'dart:io';
import 'package:blonix/data/repository/verification_repository.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VerificationState {
  final int currentStep;
  final String? firstName;
  final String? lastName;
  final String? dob; // Simplified for now
  final String? nationality;
  final String? idType;
  final String? idNumber;
  final File? idFrontImage;
  final File? idBackImage;
  final bool isLoading;
  final String? livenessUrl;
  final String? verificationStatus;
  final String? idExpiryDate;
  final bool idHasNoExpiryDate;

  VerificationState({
    this.currentStep = 0,
    this.firstName,
    this.lastName,
    this.dob,
    this.nationality,
    this.idType,
    this.idNumber,
    this.idFrontImage,
    this.idBackImage,
    this.isLoading = false,
    this.livenessUrl,
    this.verificationStatus,
    this.idExpiryDate,
    this.idHasNoExpiryDate = false,
  });

  VerificationState copyWith({
    int? currentStep,
    String? firstName,
    String? lastName,
    String? dob,
    String? nationality,
    String? idType,
    String? idNumber,
    File? idFrontImage,
    File? idBackImage,
    bool? isLoading,
    String? livenessUrl,
    String? verificationStatus,
    String? idExpiryDate,
    bool? idHasNoExpiryDate,
  }) {
    return VerificationState(
      currentStep: currentStep ?? this.currentStep,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dob: dob ?? this.dob,
      nationality: nationality ?? this.nationality,
      idType: idType ?? this.idType,
      idNumber: idNumber ?? this.idNumber,
      idFrontImage: idFrontImage ?? this.idFrontImage,
      idBackImage: idBackImage ?? this.idBackImage,
      isLoading: isLoading ?? this.isLoading,
      livenessUrl: livenessUrl ?? this.livenessUrl,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      idExpiryDate: idExpiryDate ?? this.idExpiryDate,
      idHasNoExpiryDate: idHasNoExpiryDate ?? this.idHasNoExpiryDate,
    );
  }
}

class VerificationNotifier extends Notifier<VerificationState> {
  final VerificationRepository _verificationRepository =
      VerificationRepository();

  @override
  VerificationState build() {
    return VerificationState();
  }

  void nextStep() {
    state = state.copyWith(currentStep: state.currentStep + 1);
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void updateFormData({
    String? firstName,
    String? lastName,
    String? dob,
    String? nationality,
    String? idType,
    String? idNumber,
    String? idExpiryDate,
    bool? idHasNoExpiryDate,
  }) {
    final hasNoExpiryDate = idHasNoExpiryDate ?? state.idHasNoExpiryDate;
    state = state.copyWith(
      firstName: firstName ?? state.firstName,
      lastName: lastName ?? state.lastName,
      dob: dob ?? state.dob,
      nationality: nationality ?? state.nationality,
      idType: idType ?? state.idType,
      idNumber: idNumber ?? state.idNumber,
      idExpiryDate: hasNoExpiryDate ? '' : (idExpiryDate ?? state.idExpiryDate),
      idHasNoExpiryDate: hasNoExpiryDate,
    );
  }

  void captureIdFront(File image) {
    state = state.copyWith(idFrontImage: image);
  }

  void captureIdBack(File image) {
    state = state.copyWith(idBackImage: image);
  }

  void reset() {
    state = VerificationState();
  }

  Future<bool> submitKyc(BuildContext context) async {
    // Check validation based on ID Type
    bool isPassport = state.idType == 'Passport';

    if (state.idFrontImage == null) {
      CustomSnackBar.showError(
        context,
        message: t.verification.scan.upload_id_front,
      );
      return false;
    }

    if (!isPassport && state.idBackImage == null) {
      CustomSnackBar.showError(
        context,
        message: t.verification.scan.upload_id_back,
      );
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        throw Exception('Authentication token not found');
      }

      // Nationality is stored as country code (same list as apply card) or legacy name
      final countryArea =
          (state.nationality != null && state.nationality!.length == 2)
          ? state.nationality!
          : _mapCountryToCode(state.nationality ?? '');
      final cardHasNoExpiry =
          state.idType == 'Identity Card / National ID' &&
          state.idHasNoExpiryDate;

      await _verificationRepository.submitKyc(
        token: token,
        countryArea: countryArea,
        firstNameEn: state.firstName ?? '',
        lastNameEn: state.lastName ?? '',
        birthday: state.dob ?? '',
        identityCardType: _mapIdTypeToCode(state.idType ?? ''),
        identityCard: state.idNumber ?? '',
        cardHasNoExpiry: cardHasNoExpiry,
        identityCardValidityTime: cardHasNoExpiry ? null : state.idExpiryDate,
        frontImage: state.idFrontImage!,
        // Reverted debug hack: backImage is nullable for Passport
        backImage: state.idBackImage,
      );

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: t.verification.steps.kyc_submitted_successfully,
        );
        // Step 4: Fetch Liveness URL
        await fetchLivenessUrl(context);
        return true;
      }
    } catch (e) {
      if (context.mounted) {
        CustomSnackBar.showError(
          context,
          message: t.apply_card.something_went_wrong,
        );
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<void> fetchLivenessUrl(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null) throw Exception('Authentication token not found');

      final response = await _verificationRepository.getLivenessUrl(token);

      final url =
          response['data']?['url'] ?? response['url'] ?? response.toString();

      state = state.copyWith(livenessUrl: url);

      state = state.copyWith(currentStep: 4);
    } catch (e) {
      if (context.mounted) {
        CustomSnackBar.showError(
          context,
          message: t.apply_card.something_went_wrong,
        );
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> jumpToLiveness(BuildContext context) async {
    state = state.copyWith(currentStep: 4);
    await fetchLivenessUrl(context);
  }

  Future<void> fetchVerificationStatusForProfile() async {
    // Check status silently without navigation
    state = state.copyWith(isLoading: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null) return;

      final response = await _verificationRepository.getKycStatus(token);
      final kycStatus = response['data']?['kycStatus'];

      if (kycStatus == 'approved') {
        state = state.copyWith(verificationStatus: 'SUCCESS');
      } else if (kycStatus == 'submitted') {
        try {
          final livenessResponse = await _verificationRepository
              .getLivenessStatus(token);
          final livenessData = livenessResponse['data'];
          final isCompleted = livenessData?['completed'] == true;
          final status = livenessData?['status'] ?? 'Unknown';

          if (isCompleted) {
            // "PENDING", "SUCCESS", or "APPROVED"
            state = state.copyWith(verificationStatus: status);
          } else {
            // KYC submitted but Liveness not done.
            // Mark as PENDING so Profile shows "In Progress".
            state = state.copyWith(verificationStatus: 'PENDING');
          }
        } catch (e) {
          // If liveness check fails but KYC is submitted, still show In Progress
          state = state.copyWith(verificationStatus: 'PENDING');
        }
      } else if (kycStatus == 'not_submitted') {
        state = state.copyWith(verificationStatus: 'not_submitted');
      } else if (kycStatus == 'rejected') {
        state = state.copyWith(verificationStatus: 'REJECTED');
      } else {
        // Unknown or other status
        state = state.copyWith(verificationStatus: null);
      }
    } catch (e) {
      state = state.copyWith(verificationStatus: 'ERROR');
      // debugPrint("Error fetching profile status: $e");
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  /// Returns true if KYC is completed (approved, or submitted with liveness done).
  /// Use before allowing card application.
  Future<bool> isKycCompletedForCardApplication() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null) return false;

      final response = await _verificationRepository.getKycStatus(token);
      final kycStatus = response['data']?['kycStatus'];

      if (kycStatus == 'approved') return true;
      if (kycStatus != 'submitted') return false;

      final livenessResponse = await _verificationRepository.getLivenessStatus(
        token,
      );
      final livenessData = livenessResponse['data'];
      return livenessData?['completed'] == true;
    } catch (_) {
      return false;
    }
  }

  Future<void> checkExistingStatus(
    BuildContext context, {
    Map<String, dynamic>? initialData,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      String? kycStatus;
      Map<String, dynamic>? livenessData;

      if (initialData != null) {
        kycStatus = initialData['kyc'];
        livenessData = initialData['liveness'];
      } else {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('token');
        if (token == null) return;

        final response = await _verificationRepository.getKycStatus(token);
        kycStatus = response['data']?['kycStatus'];

        if (kycStatus == 'submitted') {
          final livenessResponse = await _verificationRepository
              .getLivenessStatus(token);
          livenessData = livenessResponse['data'];
        }
      }

      if (kycStatus == 'rejected') {
        // KYC was rejected, show status screen with rejected status
        state = state.copyWith(verificationStatus: 'REJECTED', currentStep: 5);
      } else if (kycStatus == 'approved') {
        state = state.copyWith(verificationStatus: 'SUCCESS', currentStep: 5);
      } else if (kycStatus == 'submitted') {
        // Step 2: Check Liveness Status
        try {
          final isCompleted = livenessData?['completed'] == true;
          final status = livenessData?['status'] ?? 'Unknown';

          if (isCompleted) {
            // Already completed liveness, go to status screen
            state = state.copyWith(verificationStatus: status, currentStep: 5);
          } else {
            // Not completed, go to liveness check
            if (context.mounted) {
              await jumpToLiveness(context);
            }
          }
        } catch (e) {
          if (context.mounted) {
            await jumpToLiveness(context);
          }
        }
      }
      // If 'not_submitted', do nothing (stay on form step 0/1)
    } catch (e) {
      if (context.mounted) {
        CustomSnackBar.showError(
          context,
          message: t.apply_card.something_went_wrong,
        );
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> checkLivenessStatus(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null) throw Exception('Authentication token not found');

      final response = await _verificationRepository.getLivenessStatus(token);
      // User said "show inprogress or success".
      // Assuming response has status field.
      final status =
          response['data']?['status'] ?? response['status'] ?? 'Unknown';

      state = state.copyWith(verificationStatus: status);
      // Move to Status Step (Step 5)
      state = state.copyWith(currentStep: 5);
    } catch (e) {
      if (context.mounted) {
        CustomSnackBar.showError(
          context,
          message: t.apply_card.something_went_wrong,
        );
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  String _mapCountryToCode(String country) {
    // Basic mapping based on user request. Expand as needed.
    switch (country) {
      case 'India':
        return 'IN';
      case 'Nigeria':
        return 'NG';
      case 'Ghana':
        return 'GH';
      case 'Kenya':
        return 'KE';
      case 'Uganda':
        return 'UG';
      case 'South Africa':
        return 'ZA';
      case 'Tanzania':
        return 'TZ';
      case 'Rwanda':
        return 'RW';
      case 'United States':
        return 'US';
      case 'United Arab Emirates':
        return 'AE';
      case 'United Kingdom':
        return 'UK';
      default:
        return 'IN'; // Default or handle error
    }
  }

  String _mapIdTypeToCode(String idType) {
    // 0 = Identity Card / National ID
    // 1 = Passport
    // 2 = Driver License
    // 3 = Resident Permit
    // 4 = Social Security / Tax ID
    switch (idType) {
      case 'Passport':
        return '2';
      case 'Driver License':
        return '4';
      case 'Resident Permit':
        return '3';
      case 'Social Security / Tax ID':
        return '1'; // Assuming generic ID rules apply
      case 'Identity Card / National ID':
      default:
        return '1';
    }
  }
}

final verificationProvider =
    NotifierProvider<VerificationNotifier, VerificationState>(
      VerificationNotifier.new,
    );
