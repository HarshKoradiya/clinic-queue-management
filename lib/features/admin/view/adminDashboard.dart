import 'package:clinic_queue_management/global_import_export.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: 1.sw,
        height: 1.sh,

        child: Column(
          mainAxisSize: .max,
          mainAxisAlignment: .start,
          crossAxisAlignment: .start,
          children: [
            Container(
              width: 1.sw,
              height: 0.10.sh,
              decoration: BoxDecoration(
                color: ColorConfig.secondaryColor
              ),
              child: Row(
                mainAxisSize: .max,
                mainAxisAlignment: .spaceBetween,
                crossAxisAlignment: .center,
                children: [
                  Padding(
                    padding:  EdgeInsets.only(left: 8.w),
                    child: Text.rich(
                        TextSpan(
                          text: "Welcome, ",
                          children: [
                            TextSpan(
                              text: Provider.of<AuthController>(context,listen: false).user!.name
                            )
                          ],
                          style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.white)
                        )
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 100.h,),
            
            ListView.builder(
              shrinkWrap: true,
              itemCount: 3,
              itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Container(
                  width: 100.w,
                  height: 200.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.r)
                  ),
                ),
              );
            }
            )
          ],
        ),
      ),
    );
  }
}