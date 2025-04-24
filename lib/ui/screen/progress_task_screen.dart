

import 'package:flutter/material.dart';
import 'package:task_maneger_project/data/model/task_list_model.dart';
import 'package:task_maneger_project/data/model/task_model.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';
import 'package:task_maneger_project/ui/widget/centred_circle_progress_indicater.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';
import 'package:task_maneger_project/ui/widget/task_card.dart';

class ProgressTaskScreen extends StatefulWidget {
  const ProgressTaskScreen({super.key});

  @override
  State<ProgressTaskScreen> createState() => _ProgressTaskScreenState();
}

class _ProgressTaskScreenState extends State<ProgressTaskScreen> {
  List<TaskModel> _taskList = [];
  bool _getProgressTaskInProgress = false;

  @override
  void initState() {
    _getAllProgressTask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Visibility(
        visible: _getProgressTaskInProgress == false,
        replacement: const CentredCircleProgressIndicater(),
        child: ListView.separated(
          itemCount: _taskList.length,
          itemBuilder: (context, index) {
            return TaskCard(

              buttonName: 'Progress ',
              taskStatus: TaskStatus.progress,
              taskModel: _taskList[index],
              refreshTask: _getAllProgressTask,

            );
          },
          separatorBuilder: (context, index) => const SizedBox(height: 8),
        ),
      ),
    );
  }

  Future<void> _getAllProgressTask() async {
    _getProgressTaskInProgress = true;
    setState(() {});
    NetworkResponse response = await NetworkClient.getRequest(
      url: ApiUrl.listTaskByStatus('Progress'),
    );
    if (response.isSuccess) {
      TaskListModel taskListModel = TaskListModel.fromJson(response.data ?? {});
      _taskList = taskListModel.taskList;
    } else {
      ScaffoldMessage(context, response.errorMessage, true);
    }
    _getProgressTaskInProgress = false;
    setState(() {});
  }
}
