import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_maneger_project/ui/controllers/reset_password_controller.dart';
import 'package:task_maneger_project/ui/widget/background_screen.dart';
import 'package:task_maneger_project/ui/widget/centred_circle_progress_indicater.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _newPassTEController = TextEditingController();
  final TextEditingController _confirmnewPassTEController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final ResetPasswordController _resetPasswordController =
      Get.find<ResetPasswordController>();
  bool isTap = true;

  final Map<String, dynamic> emailAndOtp = Get.arguments;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundScreen(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 80),
                Text(
                  'Set Password',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Minimum length password 8 character with letter and number combination',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _newPassTEController,
                  // obscureText:isTap ,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(hintText: 'New Password'),
                  validator: (String? value) {
                    if (value?.isEmpty ?? true) {
                      return 'Required new password';
                    } else if (!RegExp(
                      r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
                    ).hasMatch(value!)) {
                      return 'Set strong password';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _confirmnewPassTEController,
                  obscureText: isTap,
                  decoration: InputDecoration(
                    hintText: 'Confirm New Password',
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isTap = !isTap;
                        });
                      },
                      icon:
                          isTap
                              ? Icon(Icons.visibility_off)
                              : Icon(Icons.visibility),
                    ),
                  ),
                  validator: (String? value) {
                    if (value?.isEmpty ?? true) {
                      return 'Confirm password required';
                    } else if (_newPassTEController.text !=
                        _confirmnewPassTEController.text) {
                      return 'New password and Confirm password should be same';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                GetBuilder<ResetPasswordController>(
                  builder: (controller) {
                    return Visibility(
                      visible: controller.resetPasswordInProgress == false,
                      replacement: CentredCircleProgressIndicater(),
                      child: ElevatedButton(
                        onPressed: _onTapSubmit,
                        child: const Text('Confirm'),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 32),
                Center(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        color: Colors.black54,
                        fontWeight: FontWeight.w400,
                      ),
                      children: [
                        TextSpan(text: 'Have account? '),
                        TextSpan(
                          text: 'Sign In',
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.w500,
                          ),
                          recognizer:
                              TapGestureRecognizer()..onTap = _onTapSignIn,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSubmit() {
    if (_formKey.currentState!.validate()) {
      _passWordSubmited();
    }
  }

  Future<void> _passWordSubmited() async {
    final bool isSuccess = await _resetPasswordController.resetPassword(
      emailAndOtp['email'],
      emailAndOtp['OTP'],
      _newPassTEController.text,
    );
    if (isSuccess) {
      Get.offNamedUntil('/loginScreen', (predicate) => false);
      ScaffoldMessage(context, 'Password reset successFully!!');
    } else {
      ScaffoldMessage(context, _resetPasswordController.errorMessage!, true);
    }
  }

  void _onTapSignIn() {
    Get.toNamed('/loginScreen');
  }

  @override
  void dispose() {
    _newPassTEController.dispose();
    _confirmnewPassTEController.dispose();
    super.dispose();
  }
}
