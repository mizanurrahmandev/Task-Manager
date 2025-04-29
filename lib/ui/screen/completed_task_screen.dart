import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_maneger_project/ui/widget/centred_circle_progress_indicater.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';
import 'package:task_maneger_project/ui/widget/task_card.dart';

import '../controllers/status_by _all_task_controller.dart';

class CompletedTaskScreen extends StatefulWidget {
  const CompletedTaskScreen({super.key});

  @override
  State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
}

class _CompletedTaskScreenState extends State<CompletedTaskScreen> {
  final StatusByAllTaskController _statusByAllTaskController =
      Get.find<StatusByAllTaskController>();

  @override
  void initState() {
    _getCompletedTask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Builder(
        builder: (context) {
          return GetBuilder<StatusByAllTaskController>(
            builder: (controller) {
              return Visibility(
                visible: controller.getAllTaskInProgress == false,
                replacement: const CentredCircleProgressIndicater(),
                child: ListView.separated(
                  itemCount: controller.allTaskList.length,
                  itemBuilder: (context, index) {
                    return TaskCard(
                      buttonName: 'Completed',
                      taskStatus: TaskStatus.completed,
                      taskModel: controller.allTaskList[index],
                      refreshTask: _getCompletedTask,
                    );
                  },
                  separatorBuilder:
                      (context, index) => const SizedBox(height: 8),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _getCompletedTask() async {
    final bool isSuccess = await _statusByAllTaskController.getALlTaskByStats(
      'Completed',
    );
    if (!isSuccess) {
      ScaffoldMessage(context, _statusByAllTaskController.errorMessage!, true);
    }
  }
}
