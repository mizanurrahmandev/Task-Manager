import 'package:get/get.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';

class PinVerifyController extends GetxController {
  bool _pinVerifyInProgress = false;

  bool get pinVerifyInProgress => _pinVerifyInProgress;
  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<bool> pinVerify(String email, String otp) async {
    bool isSuccess = false;
    _pinVerifyInProgress = true;
    update();
    NetworkResponse response = await NetworkClient.getRequest(
      url: ApiUrl.recoverVerifyOtp(email, otp),
    );
    if (response.isSuccess) {
      isSuccess = true;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
    }
    _pinVerifyInProgress = false;
    update();
    return isSuccess;
  }
}
