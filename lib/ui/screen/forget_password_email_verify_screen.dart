import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_maneger_project/ui/controllers/email_verify_controller.dart';

import 'package:task_maneger_project/ui/widget/background_screen.dart';
import 'package:task_maneger_project/ui/widget/centred_circle_progress_indicater.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';

class ForgetPasswordEmailVerifyScreen extends StatefulWidget {
  const ForgetPasswordEmailVerifyScreen({super.key});

  @override
  State<ForgetPasswordEmailVerifyScreen> createState() =>
      _ForgetPasswordEmailVerifyScreenState();
}

class _ForgetPasswordEmailVerifyScreenState
    extends State<ForgetPasswordEmailVerifyScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final EmailVerifyController _emailVerifyController =
      Get.find<EmailVerifyController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundScreen(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 80),
                Text(
                  'Your Email Address',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'A 6 digit verification pin will send to your email address',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(color: Colors.grey),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _emailTEController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(hintText: 'Email'),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Required a email';
                    } else if (!RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    ).hasMatch(value!)) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                GetBuilder<EmailVerifyController>(
                  builder: (controller) {
                    return Visibility(
                      visible: controller.emailVerifyInProgress == false,
                      replacement: const CentredCircleProgressIndicater(),
                      child: ElevatedButton(
                        onPressed: _ontapSubmit,
                        child: const Icon(Icons.arrow_circle_right_outlined),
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
                              TapGestureRecognizer()..onTap = _onTapSign,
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

  void _ontapSubmit() {
    if (_formKey.currentState!.validate()) {
      _verificationEmailSubmit();
    }
  }

  Future<void> _verificationEmailSubmit() async {
    final email = _emailTEController.text;
    final bool isSuccess = await _emailVerifyController.emailVerify(email);

    if (isSuccess) {
      Get.toNamed('/pinVerifyScreen', arguments: email);
      ScaffoldMessage(context, 'Send Email SuccessFully!');
    } else {
      ScaffoldMessage(context, _emailVerifyController.errorMessage!, true);
    }
  }

  void _onTapSign() {
    Get.back();
  }
}
