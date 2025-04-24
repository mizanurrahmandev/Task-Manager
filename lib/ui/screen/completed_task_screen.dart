import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_maneger_project/data/model/task_list_model.dart';
import 'package:task_maneger_project/data/model/task_model.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';
import 'package:task_maneger_project/ui/widget/centred_circle_progress_indicater.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';
import 'package:task_maneger_project/ui/widget/task_card.dart';

class CompletedTaskScreen extends StatefulWidget {
  const CompletedTaskScreen({super.key});

  @override
  State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
}

class _CompletedTaskScreenState extends State<CompletedTaskScreen> {
  List<TaskModel> _taskList = [];
  bool _completedTaskInProgress = false;

  @override
  void initState() {
    _getCompletedTask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Visibility(
        visible: _completedTaskInProgress == false,
        replacement: const CentredCircleProgressIndicater(),
        child: ListView.separated(
          itemCount: _taskList.length,
          itemBuilder: (context, index) {
            return TaskCard(
              buttonName: 'Completed',
              taskStatus: TaskStatus.completed,
              taskModel: _taskList[index],
              refreshTask: _getCompletedTask,

            );
          },
          separatorBuilder: (context, index) => const SizedBox(height: 8),
        ),
      ),
    );
  }

  Future<void> _getCompletedTask() async {
    _completedTaskInProgress = true;
    setState(() {});
    NetworkResponse response = await NetworkClient.getRequest(
      url: ApiUrl.listTaskByStatus('Completed'),
    );
    if (response.isSuccess) {
      TaskListModel taskListModel = TaskListModel.fromJson(response.data ?? {});
      _taskList = taskListModel.taskList;
    } else {
      ScaffoldMessage(context, response.errorMessage, true);
    }
    _completedTaskInProgress = false;
    setState(() {});
  }
}
