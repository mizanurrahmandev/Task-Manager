import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_maneger_project/ui/controllers/auth_controller.dart';

class TMAppBar extends StatelessWidget implements PreferredSizeWidget {
  TMAppBar({super.key, this.fromAppBar,this.onUpdateAppbar});

  final bool? fromAppBar;
   final VoidCallback? onUpdateAppbar;

  bool _showPhoto(String? photo) {
    return photo != null && photo.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {

        return AppBar(
          title: GestureDetector(
            onTap: () {
              if (fromAppBar ?? false) {
                return;
              }
              _onTapProfile(context);
            },
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: _showPhoto(AuthController.userModel?.photo) ?MemoryImage(
                    base64Decode(AuthController.userModel?.photo ?? ''),
                  ): null,

                  // child: Icon(Icons.person),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(

                        AuthController.userModel?.fullName??'Unknown',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.copyWith(color: Colors.white),
                      ),
                      Text(
                        AuthController.userModel?.email??'Unknown',
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => _onTapLogOut(context),
                  icon: Icon(Icons.login_outlined),
                ),
              ],
            ),
          ),
          backgroundColor: Colors.green,
        );


  }

  void _onTapProfile(BuildContext context) {
    Navigator.pushNamed(context, '/updateProfile',arguments: (){

      onUpdateAppbar!();
    });
  }

  Future<void> _onTapLogOut(BuildContext context) async {
    await AuthController.userDataClear();
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}