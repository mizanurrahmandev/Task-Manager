import 'package:get/get.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';

class UpdateTaskStatusController extends GetxController {
  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<bool> updateTaskStatus(String id, String status) async {
    bool isSuccess = false;
    NetworkResponse response = await NetworkClient.getRequest(
      url: ApiUrl.updateTaskStatus(id, status),
    );
    if (response.isSuccess) {
      isSuccess = true;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
    }
    return isSuccess;
  }
}
