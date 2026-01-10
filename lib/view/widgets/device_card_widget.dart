import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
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
  bool _isRemoving = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kLightBlockColor,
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
                    onPressed: _isRemoving ? null : () {
                      _showRemoveDialog(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isRemoving ? Colors.red.withOpacity(0.6) : Colors.red,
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
                        if (_isRemoving)
                          const SizedBox(
                            width: 15,
                            height: 15,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        else
                          const Icon(
                            Icons.delete_outline,
                            size: 15,
                            color: Colors.white,
                          ),
                        const SizedBox(width: 8),
                        MyText(
                          text: _isRemoving ? t.security.advanced_security.removing : t.security.advanced_security.remove_device,
                          size: 14,
                          weight: FontWeight.w600,
                          color: Colors.white,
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

      children: [
        MyText(text: label, size: 14, color: kAppGreyColor),
        Expanded(
          child: MyText(text: value, textAlign: TextAlign.end,size: 14, color: Colors.white),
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
          text: t.security.advanced_security.remove_device,
          size: 18,
          weight: FontWeight.w600,
          color: Colors.white,
        ),
        content: MyText(
          text: t.security.advanced_security.remove_device_confirm,
          size: 14,
          color: kAppTextColor,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: MyText(text: t.buttons.cancel, size: 14, color: kAppTextColor),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              
              // Set loading state
              if (mounted) {
                setState(() {
                  _isRemoving = true;
                });
              }
              
              // Call remove device - success/error will be shown at screen level
              await ref.read(deviceProvider.notifier).removeDevice(widget.device.id);
              
              // Reset loading state only if widget is still mounted
              if (mounted) {
                setState(() {
                  _isRemoving = false;
                });
              }
            },
            child: MyText(
              text: t.security.advanced_security.remove,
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
