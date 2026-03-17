import 'package:clinic_queue_management/features/admin/model/clinicModel.dart';
import 'package:clinic_queue_management/features/admin/repository/adminRepository.dart';
import 'package:clinic_queue_management/global_import_export.dart';

class AdminController with ChangeNotifier implements AdminRepository{

  ClinicModel? clinicInfo;

  @override
  Future<ClinicModel> getClinicInfo({required BuildContext context}) async{
    return clinicInfo!;
  }
}