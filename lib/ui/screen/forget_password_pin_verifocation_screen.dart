import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';
import 'package:task_maneger_project/ui/controllers/auth_controller.dart';

import 'package:task_maneger_project/ui/widget/background_screen.dart';
import 'package:task_maneger_project/ui/widget/centred_circle_progress_indicater.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';

class ForgetPasswordPinVerifocationScreen extends StatefulWidget {
  const ForgetPasswordPinVerifocationScreen({super.key,});




  @override
  State<ForgetPasswordPinVerifocationScreen> createState() =>
      _ForgetPasswordPinVerifocationScreenState();
}

class _ForgetPasswordPinVerifocationScreenState
    extends State<ForgetPasswordPinVerifocationScreen> {
  String? email;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments;
    email = args as String;
  }
  // arguments: {'email': email, 'otp': _otpTEController.text}
  // @override
  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   final args = ModalRoute.of(context)!.settings.arguments;
  //   emailAndOtp = args as Map<String, dynamic>;
  // }


  final TextEditingController _pinTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _fromVerificationPinProgress = false;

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
                  'Pin Verification',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'A 6 digit verification pin has been send to your email address',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(color: Colors.grey),
                ),
                const SizedBox(height: 24),
                PinCodeTextField(
                  controller: _pinTEController,
                  length: 6,
                  obscureText: false,
                  keyboardType: TextInputType.number,
                  animationType: AnimationType.fade,
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Required verification code';
                    }
                    return null;
                  },
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(5),
                    fieldHeight: 50,
                    fieldWidth: 50,
                    activeFillColor: Colors.white,
                    activeColor: Colors.white,
                    // disabledColor: Colors.white,
                    inactiveFillColor: Colors.white,
                    selectedFillColor: Colors.green,
                    selectedColor: Colors.white,
                    inactiveColor: Colors.white,
                  ),
                  animationDuration: Duration(milliseconds: 300),
                  backgroundColor: Colors.transparent,
                  enableActiveFill: true,
                  appContext: context,
                ),
                const SizedBox(height: 16),
                Visibility(
                  visible: _fromVerificationPinProgress == false,
                  replacement: CentredCircleProgressIndicater(),
                  child: ElevatedButton(
                    onPressed: _onTapSubmit,
                    child: const Text('Verify'),
                  ),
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
    if(_formKey.currentState!.validate()){
      _verifyPin();
    }


  }

  Future<void> _verifyPin() async {
    _fromVerificationPinProgress = true;
    setState(() {});
    final otp = _pinTEController.text;
     // final String? email = await AuthController.getVerifyUser('EmailVerification');

    NetworkResponse response = await NetworkClient.getRequest(
      url: ApiUrl.recoverVerifyOtp(email!, otp),
    );
    _fromVerificationPinProgress = false;
    setState(() {});
    if(response.isSuccess){
     // await AuthController.setVerifyOtp(otp);
      Navigator.pushNamed(context, '/setPassword',arguments: {'email':email,'OTP':otp});
    }else{

      ScaffoldMessage(context,response.errorMessage,true );
    }
  }

  void _onTapSignIn() {
    Navigator.pushNamed(context, '/login');
  }


}
