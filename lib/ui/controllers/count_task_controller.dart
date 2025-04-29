import 'package:get/get.dart';
import 'package:task_maneger_project/data/model/task_status_count_list_model.dart';
import 'package:task_maneger_project/data/model/task_status_count_model.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';

class CountTaskController extends GetxController {
  List<TaskStatusCountModel> _taskListCount = [];

  List<TaskStatusCountModel> get taskListCount => _taskListCount;
  bool _getAllTaskCountInProgress = false;

  bool get getAllTaskCountInProgress => _getAllTaskCountInProgress;
  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<bool> getTaskCount() async {
    bool isSuccess = false;
    _getAllTaskCountInProgress = true;
    update();
    NetworkResponse response = await NetworkClient.getRequest(
      url: ApiUrl.taskStatusCount,
    );
    if (response.isSuccess) {
      TaskStatusCountListModel taskStatusCountListModel =
          TaskStatusCountListModel.fromJson(response.data ?? {});
      _taskListCount = taskStatusCountListModel.statusList;
      isSuccess = true;
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMessage;
    }
    _getAllTaskCountInProgress = false;
    update();
    return isSuccess;
  }
}
