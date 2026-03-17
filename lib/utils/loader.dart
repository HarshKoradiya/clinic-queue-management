import 'package:clinic_queue_management/global_import_export.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
class Loader {
  static Future showProgressDialog(BuildContext context) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.white.withOpacity(0.4),
      // Prevents closing on tap outside
      builder: (BuildContext context) {
        return SpinKitFadingCube(
          color: ColorConfig.primaryColor,
          size: 50,
        );
      },
    );
  }

  static dismissDialogue(BuildContext context){
    if (!context.mounted) return;

    // Check if there is actually something to pop
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }
}