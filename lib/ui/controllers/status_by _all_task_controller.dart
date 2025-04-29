import 'package:get/get.dart';
import 'package:task_maneger_project/data/model/task_list_model.dart';
import 'package:task_maneger_project/data/model/task_model.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';

class StatusByAllTaskController extends GetxController {
  List<TaskModel> _allTaskList = [];

  List<TaskModel> get allTaskList => _allTaskList;
  bool _getAllTaskInProgress = false;

  bool get getAllTaskInProgress => _getAllTaskInProgress;
  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<bool> getALlTaskByStats(String status) async {
    bool isSuccess = false;
    _getAllTaskInProgress = true;
    update();
    NetworkResponse response = await NetworkClient.getRequest(
      url: ApiUrl.listTaskByStatus(status),
    );
    if (response.isSuccess) {
      TaskListModel taskListModel = TaskListModel.fromJson(response.data ?? {});
      _allTaskList = taskListModel.taskList;
      isSuccess = true;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
    }
    _getAllTaskInProgress = false;
    update();
    return isSuccess;
  }
}
