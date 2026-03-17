import 'package:clinic_queue_management/global_import_export.dart';
class NetworkFunction{

  Future<void>unValidateAndLoggedOut() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.clear();
    ApiConfig.accessToken = '';
  }

  Future<SharedPreferences> getSharedPreferences()async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs;
  }

  Future<String?>getAccessTokenFromLocal()async{
    SharedPreferences prefs = await getSharedPreferences();
    return prefs.getString('accessToken');
  }

  Future<bool>getLoginStatus()async{
    SharedPreferences prefs = await getSharedPreferences();
    return prefs.getBool('isLoggedIn')??false;
  }

}