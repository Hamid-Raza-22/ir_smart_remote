import 'package:flutter/material.dart';
import 'package:get/get.dart' hide GetNumUtils;
import '../../../export.dart';
import 'package:flutter_animate/flutter_animate.dart';


class RemoteControlPage extends StatelessWidget {
  const RemoteControlPage({super.key});

  @override
  Widget build(BuildContext context) {
    final RemoteControlController controller = Get.find();
    final Device? device = Get.arguments as Device?;

    if (device != null) {
      controller.setDevice(device);
    }

    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF0A0E21)
          : const Color(0xFFF5F7FA),
      body: SafeArea(
        child: GetBuilder<RemoteControlController>(
          builder: (controller) {
            if (controller.currentDevice == null) {
              return _buildNoDeviceSelected(context);
            }

            return Column(
              children: [
                _buildHeader(context, controller),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: _buildRemoteLayout(controller.currentDevice!.type)
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.1, end: 0),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, RemoteControlController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    color: Theme.of(context).primaryColor,
                    size: 20,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      controller.currentDevice?.name ?? 'Remote Control',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${controller.currentDevice?.brand} ${controller.currentDevice?.model ?? ''}',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              _buildConnectionStatus(context, controller),
            ],
          ),
          const SizedBox(height: 16),
          _buildQuickStats(context, controller),
        ],
      ),
    ).animate().slideY(begin: -0.2, end: 0, duration: 500.ms);
  }

  Widget _buildConnectionStatus(BuildContext context, RemoteControlController controller) {
    return Obx(() => Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: controller.isTransmitting
            ? Colors.green.withOpacity(0.1)
            : Theme.of(context).primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: controller.isTransmitting ? Colors.green : Colors.orange,
              shape: BoxShape.circle,
            ),
          ).animate(onPlay: (controller) => controller.repeat())
              .scale(duration: 1.seconds, begin: const Offset(1, 1), end: const Offset(1.2, 1.2))
              .then()
              .scale(duration: 1.seconds, begin: const Offset(1.2, 1.2), end: const Offset(1, 1)),
          const SizedBox(width: 6),
          Text(
            controller.isTransmitting ? 'Active' : 'Ready',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: controller.isTransmitting ? Colors.green : Colors.orange,
            ),
          ),
        ],
      ),
    ));
  }

  Widget _buildQuickStats(BuildContext context, RemoteControlController controller) {
    final device = controller.currentDevice;
    if (device?.type == DeviceType.ac) {
      return Obx(() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatChip(
            context,
            icon: Icons.thermostat,
            label: '${controller.currentTemperature}°C',
            color: Colors.blue,
          ),
          _buildStatChip(
            context,
            icon: Icons.air,
            label: controller.currentMode,
            color: Colors.green,
          ),
          _buildStatChip(
            context,
            icon: Icons.speed,
            label: controller.currentFanSpeed,
            color: Colors.orange,
          ),
        ],
      ));
    }
    return const SizedBox.shrink();
  }

  Widget _buildStatChip(BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoDeviceSelected(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.devices_other,
              size: 64,
              color: Theme.of(context).primaryColor,
            ),
          ).animate()
              .scale(duration: 500.ms, curve: Curves.elasticOut),
          const SizedBox(height: 24),
          Text(
            'No Device Selected',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Please select a device from the home screen',
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Go Back'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRemoteLayout(DeviceType type) {
    switch (type) {
      case DeviceType.tv:
      case DeviceType.setTopBox:
      case DeviceType.projector:
        return const TVRemoteLayout();
      case DeviceType.ac:
        return const ACRemoteLayout();
      // case DeviceType.fan:
      //   return const FanRemoteLayout();
      default:
        return const TVRemoteLayout();
    }
  }
}