import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:task_maneger_project/ui/controllers/auth_controller.dart';
import 'package:task_maneger_project/ui/utils/assets_paths.dart';
import 'package:task_maneger_project/ui/widget/background_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _moveToNextScreen();
  }

  Future<void> _moveToNextScreen() async {
    final bool isLoggedIn = await AuthController.checkedIfUserLoggedIn();

    await Future.delayed(Duration(seconds: 2));
    isLoggedIn
        ?Get.offNamedUntil('/mainButtomNavScreen', (predicate)=>false)
        : Get.offNamedUntil('/loginScreen', (predicate)=>false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundScreen(
        child: Center(child: SvgPicture.asset(AssetsPaths.logoSvg, width: 110)),
      ),
    );
  }
}
