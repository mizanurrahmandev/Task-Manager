import 'package:flutter/material.dart';
import 'package:task_maneger_project/data/model/task_list_model.dart';
import 'package:task_maneger_project/data/model/task_model.dart';
import 'package:task_maneger_project/data/model/task_status_count_list_model.dart';
import 'package:task_maneger_project/data/model/task_status_count_model.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';
import 'package:task_maneger_project/ui/widget/centred_circle_progress_indicater.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';
import 'package:task_maneger_project/ui/widget/summary_card.dart';
import 'package:task_maneger_project/ui/widget/task_card.dart';

class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  bool _getTaskStatusCountInProgress = false;
  bool _getNewTaskInProgress = false;
  List<TaskStatusCountModel> _taskStatusCountList = [];
  List<TaskModel> _taskList = [];

  @override
  void initState() {
    _getTaskStatusCount();
    _getAllNewTask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildSummaryCard(),

          Expanded(
            child: Visibility(
              visible: _getNewTaskInProgress==false,
              replacement: const CentredCircleProgressIndicater(),
              child: ListView.separated(
                itemCount: _taskList.length,
                itemBuilder: (context, index) {
                  return TaskCard(
                    buttonName: 'New Task',
                    taskStatus: TaskStatus.sNew,
                    taskModel: _taskList[index],
                    refreshTask: _getAllNewTask,
                    refreshStatus: _getTaskStatusCount,


                  );
                },
                separatorBuilder: (context, index) => const SizedBox(height: 8),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onTapAddNewTask,
        child: Icon(Icons.add),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return SingleChildScrollView(
      child: SizedBox(
        height: 105,
        child: Visibility(
          visible: _getTaskStatusCountInProgress == false,
          replacement: const CentredCircleProgressIndicater(),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _taskStatusCountList.length,
            itemBuilder: (context, index) {
              return SummaryCard(
                title: _taskStatusCountList[index].status,
                count: _taskStatusCountList[index].count,
              );
            },
          ),
        ),
      ),
    );
  }






  Future<void> _getTaskStatusCount() async {
    _getTaskStatusCountInProgress = true;
    setState(() {});
    NetworkResponse response = await NetworkClient.getRequest(
      url: ApiUrl.taskStatusCount,
    );
    if (response.isSuccess) {
      TaskStatusCountListModel taskStatusCountListModel =
          TaskStatusCountListModel.fromJson(response.data ?? {});
      _taskStatusCountList = taskStatusCountListModel.statusList;
      setState(() {});
    } else {
      ScaffoldMessage(context, response.errorMessage, true);
    }
    _getTaskStatusCountInProgress = false;
    setState(() {});
  }

  Future<void> _getAllNewTask() async {
    _getNewTaskInProgress = true;
    setState(() {});
    NetworkResponse response = await NetworkClient.getRequest(
      url: ApiUrl.listTaskByStatus('New'),
    );
    if (response.isSuccess) {
      TaskListModel taskListModel = TaskListModel.fromJson(response.data ?? {});
      _taskList = taskListModel.taskList;

    } else {
      ScaffoldMessage(context, response.errorMessage, true);
    }
    _getNewTaskInProgress = false;
    setState(() {});
  }


  void _onTapAddNewTask() {
    Navigator.pushNamed(context, '/addTask',arguments: (){
      _getAllNewTask();
      _getTaskStatusCount();
      setState(() {

      });

    });
  }
}
