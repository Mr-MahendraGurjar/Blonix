// lib/view/screens/device_screen.dart

import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/models/device_model.dart';
import 'package:blonix/providers/device_provider.dart';
import 'package:blonix/view/widgets/device_card_widget.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/note_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

class DeviceScreen extends ConsumerStatefulWidget {
  const DeviceScreen({super.key});

  @override
  ConsumerState<DeviceScreen> createState() => _DeviceScreenState();
}

class _DeviceScreenState extends ConsumerState<DeviceScreen> {
  bool _isLoggingOut = false;

  @override
  void initState() {
    super.initState();
    // Fetch devices when screen loads
    Future.microtask(() {
      ref.read(deviceProvider.notifier).fetchDevices();
    });
  }

  @override
  Widget build(BuildContext context) {
    final deviceState = ref.watch(deviceProvider);

    // Listen for errors and success messages
    ref.listen<DeviceState>(deviceProvider, (previous, next) {
      if (next.error != null && next.error!.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error!),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
        // Clear error after showing
        ref.read(deviceProvider.notifier).clearError();
      }
      
      if (next.successMessage != null && next.successMessage!.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.successMessage!),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
        // Clear success message after showing
        ref.read(deviceProvider.notifier).clearSuccess();
      }
    });

    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kAppBGColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 16),
        ),
        title: MyText(
          text: 'Device',
          size: 15,
          weight: FontWeight.w500,
          color: Colors.white,
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Edit action - you can implement edit mode here
            },
            icon: const Icon(Icons.edit, color: Colors.white, size: 20),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(deviceProvider.notifier).fetchDevices(),
        color: Colors.white,
        backgroundColor: kAppBGColor,
        child: Column(
          children: [
            // Warning Banner
            NoteWidget(
              title:
                  'If you detect any unusual activity, update your password immediately to ensure account security. After updating, you\'ll be logged out of all devices.',
            ),
            // Device List
            Expanded(
              child: deviceState.isLoading && deviceState.devices.isEmpty
                  ? Center(
                      child: Lottie.asset(
                        Assets.lottieLoadingAnimation,
                        height: 100,
                      ),
                    )
                  : deviceState.devices.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.devices_outlined,
                            size: 64,
                            color: kAppTextColor,
                          ),
                          const SizedBox(height: 16),
                          MyText(
                            text: 'No devices found',
                            size: 16,
                            color: kAppTextColor,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: deviceState.devices.length,
                      itemBuilder: (context, index) {
                        final device = deviceState.devices[index];
                        return DeviceCardWidget(
                          key: ValueKey(device.id),
                          device: device,
                        );
                      },
                    ),
            ),
            // Logout from all devices button
            if (deviceState.devices.length > 1)
              Container(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _isLoggingOut ? null : () => _showLogoutAllDialog(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isLoggingOut 
                          ? Colors.red.withOpacity(0.6) 
                          : Colors.red,
                      disabledBackgroundColor: Colors.red.withOpacity(0.6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _isLoggingOut
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              ),
                              const SizedBox(width: 12),
                              MyText(
                                text: 'Logging out...',
                                size: 16,
                                weight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.logout,
                                size: 20,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 8),
                              MyText(
                                text: 'Logout from All Devices',
                                size: 16,
                                weight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ],
                          ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showLogoutAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: MyText(
          text: 'Logout from All Devices',
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
        ),
        content: MyText(
          text:
              'This will log you out from all devices except the current one. You\'ll need to log in again on those devices. Are you sure?',
          size: 14,
          color: kAppTextColor,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: MyText(text: 'Cancel', size: 14, color: kAppTextColor),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              
              // Set loading state
              if (mounted) {
                setState(() {
                  _isLoggingOut = true;
                });
              }
              
              try {
                await ref.read(deviceProvider.notifier).logoutAllDevices();
                
                if (mounted) {
                  setState(() {
                    _isLoggingOut = false;
                  });
                }
              } catch (e) {
                if (mounted) {
                  setState(() {
                    _isLoggingOut = false;
                  });
                }
              }
            },
            child: MyText(
              text: 'Logout',
              size: 14,
              color: Colors.red,
              weight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
