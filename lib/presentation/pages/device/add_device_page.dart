import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../export.dart';


class AddDevicePage extends GetView<DeviceController> {
  const AddDevicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Add Device',
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildScanButton(),
            SizedBox(height: 24),
            _buildDeviceTypeSelector(),
            SizedBox(height: 24),
            _buildBrandSelector(),
            SizedBox(height: 24),
            _buildNameField(),
            SizedBox(height: 16),
            _buildModelField(),
            SizedBox(height: 32),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildScanButton() {
    return Obx(() => Card(
      child: ListTile(
        leading: controller.isScanning
            ? CircularProgressIndicator()
            : Icon(Icons.search, color: Get.theme.primaryColor),
        title: Text(controller.isScanning ? 'Scanning...' : 'Scan for Devices'),
        subtitle: Text('Automatically detect nearby IR devices'),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: controller.isScanning ? null : controller.startDeviceScan,
      ),
    ));
  }

  Widget _buildDeviceTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Device Type',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 12),
        Obx(() => Wrap(
          spacing: 8,
          runSpacing: 8,
          children: DeviceType.values.map((type) {
            final isSelected = controller.selectedDeviceType == type;
            return ChoiceChip(
              label: Text(_formatDeviceType(type)),
              selected: isSelected,
              onSelected: (_) => controller.setDeviceType(type),
            );
          }).toList(),
        )),
      ],
    );
  }

  Widget _buildBrandSelector() {
    return Obx(() {
      final deviceTypeStr = controller.selectedDeviceType.toString().split('.').last.toUpperCase();
      final brands = DeviceBrands.brands[deviceTypeStr] ?? [];

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Brand',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: controller.selectedBrand.isEmpty ? null : controller.selectedBrand,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
            ),
            hint: Text('Select brand'),
            items: brands.map((brand) => DropdownMenuItem(
              value: brand,
              child: Text(brand),
            )).toList(),
            onChanged: (value) {
              if (value != null) controller.setBrand(value);
            },
          ),
        ],
      );
    });
  }

  Widget _buildNameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Device Name',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 12),
        TextField(
          onChanged: controller.setDeviceName,
          decoration: InputDecoration(
            hintText: 'e.g., Living Room TV',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
          ),
        ),
      ],
    );
  }

  Widget _buildModelField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Model (Optional)',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 12),
        TextField(
          onChanged: controller.setDeviceModel,
          decoration: InputDecoration(
            hintText: 'e.g., UN55RU7100',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: controller.saveDevice,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          'Save Device',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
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
}// TODO Implement this library.