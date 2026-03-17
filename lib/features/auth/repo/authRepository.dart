import 'package:clinic_queue_management/global_import_export.dart';

abstract class AuthRepository {
  Future<bool> login({required String email,required String password,required BuildContext context});
}