import 'package:flutter/material.dart';
import 'package:task_maneger_project/data/model/task_list_model.dart';
import 'package:task_maneger_project/data/model/task_model.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';
import 'package:task_maneger_project/ui/widget/centred_circle_progress_indicater.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';

import '../widget/task_card.dart';

class CancelTaskScreen extends StatefulWidget {
  const CancelTaskScreen({super.key});

  @override
  State<CancelTaskScreen> createState() => _CancelTaskScreenState();
}

class _CancelTaskScreenState extends State<CancelTaskScreen> {
  List<TaskModel> _taskList = [];
  bool _cancelTaskInProgress = false;

  @override
  void initState() {
    _getCancelTask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Visibility(
        visible: _cancelTaskInProgress == false,
        replacement: const CentredCircleProgressIndicater(),
        child: ListView.separated(
          itemCount: _taskList.length,
          itemBuilder: (context, index) {
            return TaskCard(


              buttonName: 'Canceled ',
              taskStatus: TaskStatus.cancel,
              taskModel:_taskList[index],
              refreshTask: _getCancelTask,

            );
          },
          separatorBuilder: (context, index) => const SizedBox(height: 8),
        ),
      ),
    );
  }

  Future<void> _getCancelTask() async {
    _cancelTaskInProgress = true;
    setState(() {});
    NetworkResponse response = await NetworkClient.getRequest(
      url: ApiUrl.listTaskByStatus('Canceled'),
    );
    if (response.isSuccess) {
      TaskListModel taskListModel = TaskListModel.fromJson(response.data ?? {});
      _taskList = taskListModel.taskList;
    } else {
      ScaffoldMessage(context, response.errorMessage, true);
    }
    _cancelTaskInProgress = false;
    setState(() {});
  }
}
