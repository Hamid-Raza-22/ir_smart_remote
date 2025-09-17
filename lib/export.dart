// lib/export.dart

// Core exports
export 'core/constants/app_constants.dart';
export 'core/constants/ir_codes.dart';
export 'core/constants/device_brands.dart';
export 'core/errors/failures.dart';
export 'core/errors/exceptions.dart';
export 'core/use_cases/use_case.dart';
export 'core/utils/ir_blaster_service.dart';
export 'core/utils/logger.dart';
export 'core/utils/validators.dart';
export 'core/theme/app_theme.dart';
export 'core/theme/app_colors.dart';
export 'core/network/network_info.dart';

// Data exports
export 'data/data_sources/local/device_local_datasource.dart';
export 'data/data_sources/local/preference_local_datasource.dart';
export 'data/data_sources/remote/ir_codes_remote_datasource.dart';
export 'data/models/device_model.dart';
export 'data/models/ir_signal_model.dart';
export 'data/models/remote_layout_model.dart';
export 'data/repositories/device_repository_impl.dart';
export 'data/repositories/ir_signal_repository_impl.dart';

// Domain exports
export 'domain/entities/device.dart';
export 'domain/entities/ir_signal.dart';
export 'domain/entities/remote_layout.dart' hide RemoteButton;
export 'domain/repositories/device_repository.dart';
export 'domain/repositories/ir_signal_repository.dart';
export 'domain/use_cases/device/add_device.dart';
export 'domain/use_cases/device/delete_device.dart';
export 'domain/use_cases/device/get_devices.dart';
export 'domain/use_cases/device/scan_devices.dart';
export 'domain/use_cases/device/update_device.dart';
export 'domain/use_cases/ir_signal/send_ir_signal.dart';
export 'domain/use_cases/ir_signal/learn_ir_signal.dart';
export 'domain/use_cases/ir_signal/get_ir_codes.dart';

// Presentation exports
export 'presentation/bindings/home_binding.dart';
export 'presentation/bindings/device_binding.dart';
export 'presentation/bindings/remote_control_binding.dart';
export 'presentation/controllers/home_controller.dart';
export 'presentation/controllers/device_controller.dart';
export 'presentation/controllers/remote_control_controller.dart';
export 'presentation/controllers/theme_controller.dart';
export 'presentation/pages/home/home_page.dart';
export 'presentation/pages/home/widgets/device_card.dart';
export 'presentation/pages/home/widgets/device_list.dart';
export 'presentation/pages/device/add_device_page.dart';
export 'presentation/pages/device/device_detail_page.dart';
export 'presentation/pages/device/widgets/brand_selector.dart';
export 'presentation/pages/device/widgets/device_type_selector.dart';
export 'presentation/pages/remote_control/remote_control_page.dart';
export 'presentation/pages/remote_control/widgets/tv_remote_layout.dart';
export 'presentation/pages/remote_control/widgets/ac_remote_layout.dart';
export 'presentation/pages/remote_control/widgets/fan_remote_layout.dart';
export 'presentation/pages/remote_control/widgets/remote_button.dart';
export 'presentation/pages/settings/settings_page.dart';
export 'presentation/routes/app_pages.dart';
export 'presentation/routes/app_routes.dart';
export 'presentation/widgets/custom_app_bar.dart';
export 'presentation/widgets/loading_widget.dart';
export 'presentation/widgets/error_widget.dart';


export 'injection_container.dart';