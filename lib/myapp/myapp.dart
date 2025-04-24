import 'package:flutter/material.dart';
import 'package:task_maneger_project/ui/screen/add_new_task_screen.dart';
import 'package:task_maneger_project/ui/screen/forget_password_pin_verifocation_screen.dart';
import 'package:task_maneger_project/ui/screen/forget_password_verify_screen.dart';
import 'package:task_maneger_project/ui/screen/login_screen.dart';
import 'package:task_maneger_project/ui/screen/main_buttom_nav.dart';
import 'package:task_maneger_project/ui/screen/new_task_screen.dart';
import 'package:task_maneger_project/ui/screen/register_screen.dart';
import 'package:task_maneger_project/ui/screen/reset_password_screen.dart';
import 'package:task_maneger_project/ui/screen/splash_screen.dart';
import 'package:task_maneger_project/ui/screen/update_profile_screen.dart';

class TaskManager extends StatelessWidget {
  const TaskManager({super.key});

static final GlobalKey<NavigatorState>navigatorKey=GlobalKey<NavigatorState>();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: TaskManager.navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        inputDecorationTheme: InputDecorationTheme(
          helperStyle: const TextStyle(
            fontWeight: FontWeight.w400,
            color: Colors.grey,
          ),
          fillColor: Colors.white,
          filled: true,
          contentPadding: EdgeInsets.symmetric(horizontal: 16),
          border: _nonBorder(),
          enabledBorder: _nonBorder(),
          errorBorder: _nonBorder(),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              fixedSize: const Size.fromWidth(double.maxFinite),
              backgroundColor: Colors.green[400],
              foregroundColor: Colors.white,
              iconColor: Colors.white,
              iconSize: 25,
              textStyle: TextStyle(fontSize: 18,fontWeight: FontWeight.w400),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)
              )
          ),
        ),
        textTheme: const TextTheme(
          titleLarge:TextStyle(
            fontSize: 27,fontWeight: FontWeight.w700,fontFamily: 'poppins'
          ),
          bodyLarge: TextStyle(fontSize: 17,fontWeight: FontWeight.w500,fontFamily: 'poppins')
        )
      ),
      // home: SplashScreen(),


      initialRoute: '/',
      routes: {
      '/':(context)=>const SplashScreen(),
        '/login':(context)=>const LoginScreen(),
        '/register':(context)=>const RegisterScreen(),
        '/passwordVerify':(context)=>const ForgetPasswordVerifyScreen(),
        '/pinVerification':(context)=>const ForgetPasswordPinVerifocationScreen(),
        '/setPassword':(context)=>const ResetPasswordScreen(),
        '/const ':(context)=>const MainButtomNav(),
        '/addTask':(context)=>AddNewTaskScreen(),
        '/updateProfile':(context)=>const UpdateProfileScreen(),


      },
    );
  }
}
OutlineInputBorder _nonBorder(){
  return OutlineInputBorder(
    borderSide: BorderSide.none
  );
}
