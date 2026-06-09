import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:interview/view/homeScreen/home_screen.dart';


void main() {
  runApp(const FitFareApp());
}

class FitFareApp extends StatelessWidget {
  const FitFareApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
       designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        title: 'FitFare App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF121212),
          fontFamily: 'Roboto',
        ),
        home:  FitFareHomeScreen(),
      ),
    );
  }
}