import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../export.dart';

class ACRemoteLayout extends GetView<RemoteControlController> {
  const ACRemoteLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Power Button
          Center(
            child: RemoteButton(
              icon: Icons.power_settings_new,
              label: 'POWER',
              onPressed: () => controller.sendSignal('POWER'),
              color: Colors.red,
              size: 70,
            ),
          ),
          const SizedBox(height: 30),

          // Temperature Display
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Obx(
              () => Column(
                children: [
                  Text(
                    'Temperature',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        iconSize: 40,
                        onPressed: () {
                          controller.decreaseTemperature();
                          controller.sendSignal('TEMP_DOWN');
                        },
                      ),
                      const SizedBox(width: 20),
                      Text(
                        '${controller.currentTemperature}°C',
                        style: Theme.of(context).textTheme.displayMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        iconSize: 40,
                        onPressed: () {
                          controller.increaseTemperature();
                          controller.sendSignal('TEMP_UP');
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),

          // Mode Selection
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              children: [
                Text('Mode', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 15),
                Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildModeButton(
                        context,
                        icon: Icons.ac_unit,
                        label: 'Cool',
                        mode: 'COOL',
                        isSelected: controller.currentMode == 'COOL',
                      ),
                      _buildModeButton(
                        context,
                        icon: Icons.wb_sunny,
                        label: 'Heat',
                        mode: 'HEAT',
                        isSelected: controller.currentMode == 'HEAT',
                      ),
                      _buildModeButton(
                        context,
                        icon: Icons.water_drop,
                        label: 'Dry',
                        mode: 'DRY',
                        isSelected: controller.currentMode == 'DRY',
                      ),
                      _buildModeButton(
                        context,
                        icon: Icons.air,
                        label: 'Fan',
                        mode: 'FAN',
                        isSelected: controller.currentMode == 'FAN',
                      ),
                      _buildModeButton(
                        context,
                        icon: Icons.autorenew,
                        label: 'Auto',
                        mode: 'AUTO',
                        isSelected: controller.currentMode == 'AUTO',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Fan Speed Control
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  'Fan Speed',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 15),
                Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildFanSpeedButton(
                        context,
                        label: 'Low',
                        speed: 'LOW',
                        isSelected: controller.currentFanSpeed == 'LOW',
                      ),
                      _buildFanSpeedButton(
                        context,
                        label: 'Med',
                        speed: 'MEDIUM',
                        isSelected: controller.currentFanSpeed == 'MEDIUM',
                      ),
                      _buildFanSpeedButton(
                        context,
                        label: 'High',
                        speed: 'HIGH',
                        isSelected: controller.currentFanSpeed == 'HIGH',
                      ),
                      _buildFanSpeedButton(
                        context,
                        label: 'Auto',
                        speed: 'AUTO',
                        isSelected: controller.currentFanSpeed == 'AUTO',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Additional Controls
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              RemoteButton(
                icon: Icons.nightlight,
                label: 'Sleep',
                onPressed: () => controller.sendSignal('SLEEP'),
                size: 50,
              ),
              RemoteButton(
                icon: Icons.timer,
                label: 'Timer',
                onPressed: () => controller.sendSignal('TIMER'),
                size: 50,
              ),
              RemoteButton(
                icon: Icons.swap_vert,
                label: 'Swing',
                onPressed: () => controller.sendSignal('SWING'),
                size: 50,
              ),
              RemoteButton(
                icon: Icons.eco,
                label: 'Eco',
                onPressed: () => controller.sendSignal('ECO'),
                size: 50,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildModeButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String mode,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        controller.setMode(mode);
        controller.sendSignal('MODE');
      },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).primaryColor
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 30,
              color: isSelected
                  ? Colors.white
                  : Theme.of(context).iconTheme.color,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected
                    ? Colors.white
                    : Theme.of(context).textTheme.bodySmall?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFanSpeedButton(
    BuildContext context, {
    required String label,
    required String speed,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        controller.setFanSpeed(speed);
        controller.sendSignal('FAN_SPEED');
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).primaryColor
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Theme.of(context).primaryColor : Colors.grey,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected
                ? Colors.white
                : Theme.of(context).textTheme.bodyMedium?.color,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
