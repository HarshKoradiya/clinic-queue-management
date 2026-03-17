import 'package:clinic_queue_management/features/admin/model/clinicModel.dart';
import 'package:clinic_queue_management/global_import_export.dart';

abstract class AdminRepository {
  Future<ClinicModel> getClinicInfo({required BuildContext context});
}