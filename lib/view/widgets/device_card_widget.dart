import 'package:blonix/generated/assets.dart';
import 'package:blonix/models/device_model.dart';
import 'package:blonix/providers/device_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DeviceCardWidget extends ConsumerStatefulWidget {
  final Device device;

  const DeviceCardWidget({super.key, required this.device});

  @override
  ConsumerState<DeviceCardWidget> createState() => _DeviceCardWidgetState();
}

class _DeviceCardWidgetState extends ConsumerState<DeviceCardWidget> {
  final bool _showRemoveButton = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CommonImageView(
                svgPath: Assets.devicesIc,
                height: 24,
                width: 24,
                svgColor: Colors.white,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MyText(
                  text: widget.device.name,
                  size: 16,
                  weight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              if (widget.device.isCurrent)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.green, width: 1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: MyText(
                    text: 'Current',
                    size: 12,
                    color: Colors.green,
                    weight: FontWeight.w500,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),

          // Device Details
          _buildDetailRow('Time', widget.device.time),
          const SizedBox(height: 8),
          _buildDetailRow('Location', widget.device.location),
          const SizedBox(height: 8),
          _buildDetailRow('IP Address', widget.device.ipAddress),

          // Remove Button (shown on tap/edit mode)
          if (_showRemoveButton || !widget.device.isCurrent) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  height: 30,
                  child: ElevatedButton(
                    onPressed: () {
                      _showRemoveDialog(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(
                        vertical: 5,
                        horizontal: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.delete_outline,
                          size: 15,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 8),
                        Row(
                          children: [
                            MyText(
                              text: 'Remove Device',
                              size: 14,
                              weight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 90,
          child: MyText(
            text: label,
            size: 14,
            color: Colors.white.withOpacity(0.5),
          ),
        ),
        Expanded(
          child: MyText(text: value, size: 14, color: Colors.white),
        ),
      ],
    );
  }

  void _showRemoveDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: MyText(
          text: 'Remove Device',
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
        ),
        content: MyText(
          text:
              'Are you sure you want to remove this device? This action cannot be undone.',
          size: 14,
          color: Colors.white.withOpacity(0.7),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: MyText(
              text: 'Cancel',
              size: 14,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          TextButton(
            onPressed: () {
              ref.read(deviceProvider.notifier).removeDevice(widget.device.id);
              Navigator.pop(context);
            },
            child: MyText(
              text: 'Remove',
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
