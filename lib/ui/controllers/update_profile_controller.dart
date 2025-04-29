import 'dart:convert';
import 'dart:core';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';

class UpdateProfileController extends GetxController {
  XFile? _pickedImage;

  XFile? get pickedImage => _pickedImage;

  set image(XFile? pickedImage) {
    _pickedImage = pickedImage;
  }

  bool _profileUpdateInProgress = false;

  bool get profileUpdateInProgress => _profileUpdateInProgress;
  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<bool> updateProfile(
    String email,
    String firstName,
    String lastName,
    String mobile,
    String password,
  ) async {
    bool isSuccess = false;

    _profileUpdateInProgress = true;
    update();
    Map<String, dynamic> requestBody = {
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "mobile": mobile,
    };
    if (password.isNotEmpty) {
      requestBody['password'] = password;
    }
    if (_pickedImage != null) {
      List<int> imageBytes = await _pickedImage!.readAsBytes();
      String encodedImage = base64Encode(imageBytes);
      requestBody['photo'] = encodedImage;
    }

    NetworkResponse response = await NetworkClient.postRequest(
      url: ApiUrl.profileUpdate,
      body: requestBody,
    );
    if (response.isSuccess) {
      isSuccess = true;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
    }
    _profileUpdateInProgress = false;
    update();
    return isSuccess;
  }
}
