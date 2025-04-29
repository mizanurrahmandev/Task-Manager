import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_maneger_project/ui/controllers/status_by%20_all_task_controller.dart';
import 'package:task_maneger_project/ui/widget/centred_circle_progress_indicater.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';

import '../widget/task_card.dart';

class CancelTaskScreen extends StatefulWidget {
  const CancelTaskScreen({super.key});

  @override
  State<CancelTaskScreen> createState() => _CancelTaskScreenState();
}

class _CancelTaskScreenState extends State<CancelTaskScreen> {
  final StatusByAllTaskController _statusByAllTaskController =
      Get.find<StatusByAllTaskController>();

  @override
  void initState() {
    _getCancelTask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: GetBuilder<StatusByAllTaskController>(
        builder: (controller) {
          return Visibility(
            visible: controller.getAllTaskInProgress == false,
            replacement: const CentredCircleProgressIndicater(),
            child: ListView.separated(
              itemCount: controller.allTaskList.length,
              itemBuilder: (context, index) {
                return TaskCard(
                  buttonName: 'Canceled ',
                  taskStatus: TaskStatus.cancel,
                  taskModel: controller.allTaskList[index],
                  refreshTask: _getCancelTask,
                );
              },
              separatorBuilder: (context, index) => const SizedBox(height: 8),
            ),
          );
        },
      ),
    );
  }

  Future<void> _getCancelTask() async {
    final bool isSuccess = await _statusByAllTaskController.getALlTaskByStats(
      'Canceled',
    );
    if (!isSuccess) {
      ScaffoldMessage(context, _statusByAllTaskController.errorMessage!, true);
    }
  }
}
