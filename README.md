# ir_smart_remote

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   ├── ir_codes.dart
│   │   └── device_brands.dart
│   ├── errors/
│   │   ├── failures.dart
│   │   └── exceptions.dart
│   ├── usecases/
│   │   └── usecase.dart
│   ├── utils/
│   │   ├── ir_blaster_service.dart
│   │   ├── logger.dart
│   │   └── validators.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── app_colors.dart
│   └── network/
│       └── network_info.dart
├── data/
│   ├── datasources/
│   │   ├── local/
│   │   │   ├── device_local_datasource.dart
│   │   │   └── preference_local_datasource.dart
│   │   └── remote/
│   │       └── ir_codes_remote_datasource.dart
│   ├── models/
│   │   ├── device_model.dart
│   │   ├── ir_signal_model.dart
│   │   └── remote_layout_model.dart
│   └── repositories/
│       ├── device_repository_impl.dart
│       └── ir_signal_repository_impl.dart
├── domain/
│   ├── entities/
│   │   ├── device.dart
│   │   ├── ir_signal.dart
│   │   └── remote_layout.dart
│   ├── repositories/
│   │   ├── device_repository.dart
│   │   └── ir_signal_repository.dart
│   └── usecases/
│       ├── device/
│       │   ├── add_device.dart
│       │   ├── delete_device.dart
│       │   ├── get_devices.dart
│       │   ├── scan_devices.dart
│       │   └── update_device.dart
│       └── ir_signal/
│           ├── send_ir_signal.dart
│           ├── learn_ir_signal.dart
│           └── get_ir_codes.dart
├── presentation/
│   ├── bindings/
│   │   ├── home_binding.dart
│   │   ├── device_binding.dart
│   │   └── remote_control_binding.dart
│   ├── controllers/
│   │   ├── home_controller.dart
│   │   ├── device_controller.dart
│   │   ├── remote_control_controller.dart
│   │   └── theme_controller.dart
│   ├── pages/
│   │   ├── home/
│   │   │   ├── home_page.dart
│   │   │   └── widgets/
│   │   │       ├── device_card.dart
│   │   │       └── device_list.dart
│   │   ├── device/
│   │   │   ├── add_device_page.dart
│   │   │   ├── device_detail_page.dart
│   │   │   └── widgets/
│   │   │       ├── brand_selector.dart
│   │   │       └── device_type_selector.dart
│   │   ├── remote_control/
│   │   │   ├── remote_control_page.dart
│   │   │   └── widgets/
│   │   │       ├── tv_remote_layout.dart
│   │   │       ├── ac_remote_layout.dart
│   │   │       ├── fan_remote_layout.dart
│   │   │       └── remote_button.dart
│   │   └── settings/
│   │       └── settings_page.dart
│   ├── routes/
│   │   ├── app_pages.dart
│   │   └── app_routes.dart
│   └── widgets/
│       ├── custom_app_bar.dart
│       ├── loading_widget.dart
│       └── error_widget.dart
└── main.dart
```
