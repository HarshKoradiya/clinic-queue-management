import 'package:clinic_queue_management/global_import_export.dart';

class ReceptionistDashboard extends StatefulWidget {
  const ReceptionistDashboard({super.key});

  @override
  State<ReceptionistDashboard> createState() => _ReceptionistDashboardState();
}

class _ReceptionistDashboardState extends State<ReceptionistDashboard> {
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
            )
          ],
        ),
      ),
    );
  }
}
