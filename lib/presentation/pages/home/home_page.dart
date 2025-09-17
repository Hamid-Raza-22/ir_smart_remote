import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../export.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Universal IR Remote',
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () => Get.toNamed(Routes.SETTINGS),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(controller.errorMessage),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: controller.loadDevices,
                  child: Text('Retry'),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            _buildSearchBar(),
            _buildDeviceTypeFilter(),
            Expanded(
              child: _buildDeviceList(),
            ),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed(Routes.ADD_DEVICE),
        label: Text('Add Device'),
        icon: Icon(Icons.add),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        onChanged: controller.setSearchQuery,
        decoration: InputDecoration(
          hintText: 'Search devices...',
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
        ),
      ),
    );
  }

  Widget _buildDeviceTypeFilter() {
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          Obx(() => FilterChip(
            label: Text('All'),
            selected: controller.selectedDeviceType == null,
            onSelected: (_) => controller.setDeviceTypeFilter(null),
          )),
          SizedBox(width: 8),
          ...DeviceType.values.map((type) => Padding(
            padding: EdgeInsets.only(right: 8),
            child: Obx(() => FilterChip(
              label: Text(_formatDeviceType(type)),
              selected: controller.selectedDeviceType == type,
              onSelected: (_) => controller.setDeviceTypeFilter(type),
            )),
          )),
        ],
      ),
    );
  }

  Widget _buildDeviceList() {
    return Obx(() {
      final devices = controller.filteredDevices;

      if (devices.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.devices_other, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                'No devices found',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              SizedBox(height: 8),
              Text(
                'Tap the + button to add a device',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: devices.length,
        itemBuilder: (context, index) {
          return DeviceCard(
            device: devices[index],
            onTap: () {
             // controller.setDevice(devices[index]);
              Get.toNamed(Routes.REMOTE_CONTROL, arguments: devices[index]);
            },
            onFavoriteToggle: () => controller.toggleFavorite(DeviceModel.fromEntity(devices[index])),
            onDelete: () => controller.removeDevice(devices[index].id!),
          );
        },
      );
    });
  }

  String _formatDeviceType(DeviceType type) {
    switch (type) {
      case DeviceType.tv:
        return 'TV';
      case DeviceType.ac:
        return 'AC';
      case DeviceType.fan:
        return 'Fan';
      case DeviceType.setTopBox:
        return 'Set-Top Box';
      case DeviceType.projector:
        return 'Projector';
      case DeviceType.soundBar:
        return 'Sound Bar';
      case DeviceType.other:
        return 'Other';
    }
  }
}