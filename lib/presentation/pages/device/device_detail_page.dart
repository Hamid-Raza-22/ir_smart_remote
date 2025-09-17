import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../export.dart';


class DeviceDetailPage extends StatelessWidget {
  const DeviceDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Device device = Get.arguments;

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Device Details',
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () {
              // Edit device
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Device Info Card
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _getDeviceIcon(device.type),
                          size: 48,
                          color: Theme.of(context).primaryColor,
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                device.name,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '${device.brand} ${device.model ?? ''}',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Divider(),
                    SizedBox(height: 16),
                    _buildInfoRow('Type', _formatDeviceType(device.type)),
                    _buildInfoRow('Brand', device.brand),
                    if (device.model != null)
                      _buildInfoRow('Model', device.model!),
                    _buildInfoRow(
                      'Created',
                      _formatDate(device.createdAt),
                    ),
                    _buildInfoRow(
                      'Last Updated',
                      _formatDate(device.updatedAt),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),

            // IR Codes Card
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Available Commands',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: device.irCodes.keys.map((command) {
                        return Chip(
                          label: Text(command),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  IconData _getDeviceIcon(DeviceType type) {
    switch (type) {
      case DeviceType.tv:
        return Icons.tv;
      case DeviceType.ac:
        return Icons.ac_unit;
      case DeviceType.fan:
        return Icons.air;
      case DeviceType.setTopBox:
        return Icons.settings_input_hdmi;
      case DeviceType.projector:
        return Icons.videocam;
      case DeviceType.soundBar:
        return Icons.speaker;
      case DeviceType.other:
        return Icons.devices_other;
    }
  }

  String _formatDeviceType(DeviceType type) {
    switch (type) {
      case DeviceType.tv:
        return 'TV';
      case DeviceType.ac:
        return 'Air Conditioner';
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