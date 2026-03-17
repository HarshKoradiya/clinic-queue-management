export 'package:flutter/material.dart';



//region Core Package Exports
export 'package:dio/dio.dart';
export 'package:pretty_dio_logger/pretty_dio_logger.dart';
export 'package:shared_preferences/shared_preferences.dart';
export 'package:google_fonts/google_fonts.dart';
export 'package:flutter_screenutil/flutter_screenutil.dart';
export 'package:lucide_icons_flutter/lucide_icons.dart';
//endregion


//region Auth
export 'package:clinic_queue_management/features/auth/controller/authController.dart';
export 'package:clinic_queue_management/features/auth/view/authScreen.dart';
export 'package:clinic_queue_management/features/auth/repo/authRepository.dart';
//endregion

export 'package:clinic_queue_management/network/dio_client.dart';
export 'package:provider/provider.dart';


//region Network Exports
export 'package:clinic_queue_management/network/network_functions.dart';
//endregion

//region ConfigExports
export 'package:clinic_queue_management/config/color_config.dart';
export 'package:clinic_queue_management/config/api_config/api_config.dart';
export 'package:clinic_queue_management/config/app_config/app_config.dart';
//endregion