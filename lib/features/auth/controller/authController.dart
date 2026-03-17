import 'dart:convert';
import 'dart:developer';
import 'package:clinic_queue_management/features/user/model/user_model.dart';
import 'package:clinic_queue_management/network/dio_helper.dart';

import '../../../global_import_export.dart';
import '../../../utils/loader.dart';

class AuthController with ChangeNotifier implements AuthRepository{

  final Dio _dio = DioClient().dio;
  UserModel? user;

  @override
  Future<bool> login({required String email, required String password,required BuildContext context}) async {
    try{

      Loader.showProgressDialog(context);
      Response response = await _dio.post(ApiConfig.login,data: {
        "email": email,
        "password": password
      });
      dynamic body = response.data;
      if(response.statusCode == 200){
        ApiConfig.accessToken = body['token'];
        user = UserModel.fromJson(body['user']);
        if(context.mounted) Loader.dismissDialogue(context);
        return true;
      }
      else{
        if(context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: body['error'],backgroundColor: Colors.red,));
      }
    }
    on DioException catch(e){
      String message = DioHelper().getErrorMessage(e: e);
      if(context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message),backgroundColor: Colors.red,));
    }
    catch(e){
      log("Error : $e");
    }
    finally{
      if(context.mounted) Loader.dismissDialogue(context);
    }
    return false;
  }

}