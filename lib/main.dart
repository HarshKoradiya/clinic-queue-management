import "package:clinic_queue_management/global_import_export.dart";

void main() {
  runApp(
    ScreenUtilInit(
    designSize: Size(1200, 1440),
    builder: (context, child) {
      return MyApp();
    },
  ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers:[
        ChangeNotifierProvider(create: (context) => AuthController())
      ],
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Clinic Queue Management',
          theme: ThemeData(
            colorScheme: .fromSeed(seedColor: ColorConfig.primaryColor),
            scaffoldBackgroundColor: ColorConfig.scaffoldBackground,
            textTheme: GoogleFonts.plusJakartaSansTextTheme(
              Theme.of(context).textTheme.copyWith(
                  displayLarge: TextStyle(
                    fontSize: 32.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                  displayMedium: TextStyle(
                    fontSize: 24.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  titleLarge: TextStyle(
                    fontSize: 28.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                  titleMedium: TextStyle(
                    fontSize: 15.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                  titleSmall: TextStyle(
                    fontSize: 12.sp,
                    color: ColorConfig.darkColor,
                    fontWeight: FontWeight.w400,
                  ),
                  bodyLarge: TextStyle(
                    fontSize: 20.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  bodyMedium: TextStyle(
                    fontSize: 10.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                  bodySmall: TextStyle(
                    fontSize: 8.sp,
                    color: ColorConfig.black50,
                    fontWeight: FontWeight.w600,
                  ),
                  labelMedium: TextStyle(
                    fontSize: 18.sp,
                    color: ColorConfig.black50,
                    fontWeight: FontWeight.w400,
                  ),
                  labelSmall: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      color: Colors.white
                  )
              ),
            ),
          ),
          home: AuthScreen(),
        );
      },
    );
  }
}
