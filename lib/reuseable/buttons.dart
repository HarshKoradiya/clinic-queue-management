import 'package:clinic_queue_management/global_import_export.dart';

class Buttons {
  static Widget getLoginButton({required BuildContext context,required Function() onTap}){
    return ElevatedButton.icon(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(ColorConfig.darkColor)
      ),
        onPressed: onTap,
      icon: Icon(LucideIcons.chevronRight100,color: Colors.white),
        label: Text("Login",style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white)),
         );
  }
}