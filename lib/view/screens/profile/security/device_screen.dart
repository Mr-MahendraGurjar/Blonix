// lib/view/screens/device_screen.dart

import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/models/device_model.dart';
import 'package:blonix/providers/device_provider.dart';
import 'package:blonix/view/widgets/device_card_widget.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/note_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DeviceScreen extends ConsumerStatefulWidget {
  const DeviceScreen({super.key});

  @override
  ConsumerState<DeviceScreen> createState() => _DeviceScreenState();
}

class _DeviceScreenState extends ConsumerState<DeviceScreen> {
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

    // Listen for errors
    ref.listen<DeviceState>(deviceProvider, (previous, next) {
      if (next.error != null && next.error!.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error!), backgroundColor: Colors.red),
        );
        // Clear error after showing
        ref.read(deviceProvider.notifier).clearError();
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
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                  : deviceState.devices.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.devices_outlined,
                            size: 64,
                            color: Colors.white.withOpacity(0.3),
                          ),
                          const SizedBox(height: 16),
                          MyText(
                            text: 'No devices found',
                            size: 16,
                            color: Colors.white.withOpacity(0.5),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: deviceState.devices.length,
                      itemBuilder: (context, index) {
                        final device = deviceState.devices[index];
                        return DeviceCardWidget(device: device);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
