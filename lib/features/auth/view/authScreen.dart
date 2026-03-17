import 'dart:developer';

import 'package:clinic_queue_management/features/Receptionist/view/receptionistDashboard.dart';
import 'package:clinic_queue_management/features/admin/view/adminDashboard.dart';
import 'package:clinic_queue_management/features/doctor/view/doctorDashboard.dart';
import 'package:clinic_queue_management/features/patient/view/patientDashboard.dart';
import 'package:clinic_queue_management/global_import_export.dart';
import 'package:clinic_queue_management/reuseable/buttons.dart';
import 'package:clinic_queue_management/utils/loader.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {

  final _formKey = GlobalKey<FormState>();
  bool isVisible = false;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: 1.sw,
        height: 1.sh,
        child: Center(
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                  BoxShadow(
                    color: ColorConfig.primaryColor,
                    spreadRadius: 2,
                    blurRadius: 4,
                    blurStyle: BlurStyle.outer
                  )
                ]
              ),
              margin: EdgeInsetsDirectional.all(16.w),
              width: 0.5.sw,
              height: 0.5.sw,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text.rich(
                    TextSpan(
                      text: "Clinic",
                      style: Theme.of(context).textTheme.displayMedium!.copyWith(color: ColorConfig.primaryColor,fontWeight: FontWeight.bold),
                      children: [
                        TextSpan(
                          text: "Queue",
                            style: Theme.of(context).textTheme.displayMedium!.copyWith(color: Colors.black,fontWeight: FontWeight.bold),
                        )
                      ]
                    )
                  ),
                  SizedBox(height: 20.h,),
                  Text("Login",style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Colors.black)),
                  SizedBox(height: 5.h,),
                  Text("Login to access The System",style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black)),
                  SizedBox(height: 100.h,),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextFormField(
                            controller: _emailController,
                            style: TextStyle(fontSize: 12.sp),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(15.r)),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.red)
                              ),
                              filled: true,
                              fillColor: ColorConfig.scaffoldBackground,
                              prefixIcon: Icon(LucideIcons.mail,color: ColorConfig.secondaryColor,),
                              label: Text("Email",style: Theme.of(context).textTheme.bodyMedium,),
                              hint: Text("Enter your email here",style: Theme.of(context).textTheme.bodySmall!.copyWith(color: ColorConfig.black50),),
                            ),
                          ),
                          SizedBox(height: 30.h,),
                          TextFormField(
                            controller: _passwordController,
                            obscuringCharacter: "*",
                            obscureText: !isVisible,
                            style: TextStyle(fontSize: 12.sp),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(15.r)),
                              ),
                              filled: true,
                              fillColor: ColorConfig.scaffoldBackground,
                              prefixIcon: Icon(LucideIcons.lock,color: ColorConfig.secondaryColor,),
                              suffixIcon: GestureDetector(onTap: () {
                                setState(() {
                                  isVisible = !isVisible;
                                });
                              },child: Icon(isVisible?Icons.visibility_off_outlined:Icons.visibility_outlined,color: ColorConfig.secondaryColor,)),
                              label: Text("Password",style: Theme.of(context).textTheme.bodyMedium,),
                              hint: Text("Enter your password here",style: Theme.of(context).textTheme.bodySmall!.copyWith(color: ColorConfig.black50),),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 100.h,
                  ),
                  Buttons.getLoginButton(context: context, onTap: () {
                    if(_formKey.currentState!.validate()){
                      AuthController controller = Provider.of<AuthController>(context,listen: false);
                      controller.login(email: _emailController.text, password: _passwordController.text, context: context).then((value) {
                        if(value){
                          final user = controller.user;
                          if(context.mounted){
                            switch(user!.role){
                              case "admin":{
                                Navigator.of(context).push(MaterialPageRoute(builder: (context) => AdminDashboard(),));
                                break;
                              }
                              case "doctor":{
                                Navigator.of(context).push(MaterialPageRoute(builder: (context) => DoctorDashboard(),));
                                break;
                              }
                              case "receptionist":{
                                Navigator.of(context).push(MaterialPageRoute(builder: (context) => ReceptionistDashboard(),));
                                break;
                              }
                              case "patient":{
                                Navigator.of(context).push(MaterialPageRoute(builder: (context) => PatientDashboard()));
                                break;
                              }
                            }
                          }
                        }
                      },);
                    }
                  },)
                ],
              ),
            ),
        ),
      ),
    );
  }
}
