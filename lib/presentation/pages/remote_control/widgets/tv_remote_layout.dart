import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../export.dart';
class TVRemoteLayout extends GetView<RemoteControlController> {
  const TVRemoteLayout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Power and Input Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RemoteButton(
                icon: Icons.power_settings_new,
                label: 'POWER',
                onPressed: () => controller.sendSignal('POWER'),
                color: Colors.red,
                size: 60,
              ),
              RemoteButton(
                icon: Icons.input,
                label: 'INPUT',
                onPressed: () => controller.sendSignal('INPUT'),
                size: 50,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Volume and Channel Controls
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Volume Controls
              Column(
                children: [
                  RemoteButton(
                    icon: Icons.volume_up,
                    label: 'VOL+',
                    onPressed: () => controller.sendSignal('VOL_UP'),
                    onLongPress: () => controller.startContinuousSignal('VOL_UP'),
                    onLongPressEnd: () => controller.stopContinuousSignal(),
                  ),
                  const SizedBox(height: 10),
                  RemoteButton(
                    icon: Icons.volume_off,
                    label: 'MUTE',
                    onPressed: () => controller.sendSignal('MUTE'),
                    size: 40,
                  ),
                  const SizedBox(height: 10),
                  RemoteButton(
                    icon: Icons.volume_down,
                    label: 'VOL-',
                    onPressed: () => controller.sendSignal('VOL_DOWN'),
                    onLongPress: () => controller.startContinuousSignal('VOL_DOWN'),
                    onLongPressEnd: () => controller.stopContinuousSignal(),
                  ),
                ],
              ),

              // Navigation Pad
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).cardColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Center OK button
                    RemoteButton(
                      label: 'OK',
                      onPressed: () => controller.sendSignal('OK'),
                      size: 60,
                      isCircular: true,
                    ),
                    // Up
                    Positioned(
                      top: 10,
                      child: RemoteButton(
                        icon: Icons.keyboard_arrow_up,
                        onPressed: () => controller.sendSignal('UP'),
                        size: 40,
                      ),
                    ),
                    // Down
                    Positioned(
                      bottom: 10,
                      child: RemoteButton(
                        icon: Icons.keyboard_arrow_down,
                        onPressed: () => controller.sendSignal('DOWN'),
                        size: 40,
                      ),
                    ),
                    // Left
                    Positioned(
                      left: 10,
                      child: RemoteButton(
                        icon: Icons.keyboard_arrow_left,
                        onPressed: () => controller.sendSignal('LEFT'),
                        size: 40,
                      ),
                    ),
                    // Right
                    Positioned(
                      right: 10,
                      child: RemoteButton(
                        icon: Icons.keyboard_arrow_right,
                        onPressed: () => controller.sendSignal('RIGHT'),
                        size: 40,
                      ),
                    ),
                  ],
                ),
              ),

              // Channel Controls
              Column(
                children: [
                  RemoteButton(
                    icon: Icons.add,
                    label: 'CH+',
                    onPressed: () => controller.sendSignal('CH_UP'),
                  ),
                  const SizedBox(height: 10),
                  RemoteButton(
                    icon: Icons.tv,
                    label: 'GUIDE',
                    onPressed: () => controller.sendSignal('GUIDE'),
                    size: 40,
                  ),
                  const SizedBox(height: 10),
                  RemoteButton(
                    icon: Icons.remove,
                    label: 'CH-',
                    onPressed: () => controller.sendSignal('CH_DOWN'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Control Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              RemoteButton(
                icon: Icons.arrow_back,
                label: 'BACK',
                onPressed: () => controller.sendSignal('BACK'),
                size: 45,
              ),
              RemoteButton(
                icon: Icons.home,
                label: 'HOME',
                onPressed: () => controller.sendSignal('HOME'),
                size: 45,
              ),
              RemoteButton(
                icon: Icons.menu,
                label: 'MENU',
                onPressed: () => controller.sendSignal('MENU'),
                size: 45,
              ),
              RemoteButton(
                icon: Icons.info,
                label: 'INFO',
                onPressed: () => controller.sendSignal('INFO'),
                size: 45,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Number Pad
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1.5,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                if (index < 9) {
                  return RemoteButton(
                    label: '${index + 1}',
                    onPressed: () => controller.sendSignal('NUM_${index + 1}'),
                  );
                } else if (index == 9) {
                  return RemoteButton(
                    icon: Icons.closed_caption,
                    label: 'CC',
                    onPressed: () => controller.sendSignal('SUBTITLE'),
                    size: 35,
                  );
                } else if (index == 10) {
                  return RemoteButton(
                    label: '0',
                    onPressed: () => controller.sendSignal('NUM_0'),
                  );
                } else {
                  return RemoteButton(
                    icon: Icons.settings,
                    label: 'SET',
                    onPressed: () => controller.sendSignal('SETTINGS'),
                    size: 35,
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}