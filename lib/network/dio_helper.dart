import 'package:clinic_queue_management/global_import_export.dart';

class DioHelper{
  String getErrorMessage({required DioException e}) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection timeout. Please try again.";

      case DioExceptionType.sendTimeout:
        return "Send timeout. Please check your network.";

      case DioExceptionType.receiveTimeout:
        return "Receive timeout. Please try again later.";

      case DioExceptionType.badCertificate:
        return "Bad certificate. Secure connection failed.";

      case DioExceptionType.badResponse:
        if (e.response?.data is Map<String, dynamic>) {
          return e.response?.data['error'] ?? "Bad response from server.";
        } else if (e.response?.statusCode != null) {
          if(e.response?.statusCode == 401){
            NetworkFunction().unValidateAndLoggedOut();
            //Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => MobileAuthScreen()));
          }
          else if(e.response?.statusCode == 403){
            return "You are not Authorize to use this feature";
          }
          return "Error ${e.response?.statusCode}: ${e.response?.statusMessage}";
        } else {
          return "Bad response from server.";
        }

      case DioExceptionType.cancel:
        return "Request was cancelled.";

      case DioExceptionType.connectionError:
        return "Connection error. Please check your internet connection.";

      case DioExceptionType.unknown:
        return "Unknown Error Occurred";
      }
  }
}