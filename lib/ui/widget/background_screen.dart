import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task_maneger_project/ui/utils/assets_paths.dart';

class BackgroundScreen extends StatelessWidget {
  final Widget child;
  const BackgroundScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
       SvgPicture.asset(
         height:double.maxFinite ,
         width: double.maxFinite,
         AssetsPaths.backgroundSvg,fit: BoxFit.cover,),

        SafeArea(child: child)

      ],
    );
  }
}
