import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:task_maneger_project/binder_controller.dart';
import 'package:task_maneger_project/ui/screen/add_new_task_screen.dart';
import 'package:task_maneger_project/ui/screen/forget_password_pin_verifocation_screen.dart';
import 'package:task_maneger_project/ui/screen/forget_password_email_verify_screen.dart';
import 'package:task_maneger_project/ui/screen/login_screen.dart';
import 'package:task_maneger_project/ui/screen/main_buttom_nav.dart';
import 'package:task_maneger_project/ui/screen/register_screen.dart';
import 'package:task_maneger_project/ui/screen/reset_password_screen.dart';
import 'package:task_maneger_project/ui/screen/splash_screen.dart';
import 'package:task_maneger_project/ui/screen/update_profile_screen.dart';

class TaskManager extends StatelessWidget {
  const TaskManager({super.key});

static final GlobalKey<NavigatorState>navigatorKey=GlobalKey<NavigatorState>();
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: TaskManager.navigatorKey,
      debugShowCheckedModeBanner: false,
      initialBinding: BinderController(),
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
      getPages: [
        GetPage(name: '/', page:()=>const SplashScreen() ),
        GetPage(name: '/loginScreen', page: ()=> LoginScreen()),
        GetPage(name: '/registerScreen', page: ()=>const RegisterScreen()),
        GetPage(name: '/emailVerifyScreen', page: ()=> const ForgetPasswordEmailVerifyScreen()),
        GetPage(name: '/pinVerifyScreen', page: ()=>const ForgetPasswordPinVerifocationScreen()),
        GetPage(name: '/restPasswordScreen', page: ()=>const ResetPasswordScreen()),
        GetPage(name: '/mainButtomNavScreen', page: ()=> const MainButtomNav()),
        GetPage(name: '/addTaskScreen', page: ()=> const AddNewTaskScreen()),
        GetPage(name: '/updateProfileScreen', page: ()=>const UpdateProfileScreen())
      ],
    );
  }
}
OutlineInputBorder _nonBorder(){
  return OutlineInputBorder(
    borderSide: BorderSide.none
  );
}
