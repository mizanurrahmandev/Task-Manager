import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_maneger_project/ui/controllers/count_task_controller.dart';
import 'package:task_maneger_project/ui/controllers/status_by _all_task_controller.dart';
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
  final StatusByAllTaskController _statusByAllTaskController =
      Get.find<StatusByAllTaskController>();
  final CountTaskController _countTaskController =
      Get.find<CountTaskController>();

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
            child: GetBuilder<StatusByAllTaskController>(
              builder: (controller) {
                return Visibility(
                  visible: controller.getAllTaskInProgress == false,
                  replacement: const CentredCircleProgressIndicater(),
                  child: ListView.separated(
                    itemCount: controller.allTaskList.length,
                    itemBuilder: (context, index) {
                      return TaskCard(
                        buttonName: 'New Task',
                        taskStatus: TaskStatus.sNew,
                        taskModel: controller.allTaskList[index],
                        refreshTask: _getAllNewTask,
                        refreshStatus: _getTaskStatusCount,
                      );
                    },
                    separatorBuilder:
                        (context, index) => const SizedBox(height: 8),
                  ),
                );
              },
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
        child: GetBuilder<CountTaskController>(
          builder: (controller) {
            return Visibility(
              visible: controller.getAllTaskCountInProgress == false,
              replacement: const CentredCircleProgressIndicater(),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.taskListCount.length,
                itemBuilder: (context, index) {
                  return SummaryCard(
                    title: controller.taskListCount[index].status,
                    count: controller.taskListCount[index].count,
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _getTaskStatusCount() async {
    final bool isSuccess = await _countTaskController.getTaskCount();
    if (!isSuccess) {
      ScaffoldMessage(context, _countTaskController.errorMessage!, true);
    }
  }

  Future<void> _getAllNewTask() async {
    final bool isSuccess = await _statusByAllTaskController.getALlTaskByStats(
      'New',
    );
    if (!isSuccess) {
      ScaffoldMessage(context, _statusByAllTaskController.errorMessage!, true);
    }
  }

  void _onTapAddNewTask() {
    Get.toNamed(
      '/addTaskScreen',
      arguments: () {
        _getAllNewTask();
        _getTaskStatusCount();
        setState(() {});
      },
    );
  }
}
