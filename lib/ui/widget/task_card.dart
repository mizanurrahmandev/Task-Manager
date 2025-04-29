import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:task_maneger_project/data/model/task_model.dart';
import 'package:task_maneger_project/ui/controllers/delete_task_controller.dart';
import 'package:task_maneger_project/ui/controllers/update_task_status_controller.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';

enum TaskStatus { sNew, progress, completed, cancel }

class TaskCard extends StatefulWidget {
  TaskCard({
    super.key,

    required this.buttonName,
    required this.taskStatus,
    required this.taskModel,
    required this.refreshTask,
    this.refreshStatus,
  });

  final TaskModel taskModel;
  final String buttonName;
  final TaskStatus taskStatus;
  final VoidCallback refreshTask;
  VoidCallback? refreshStatus;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  final UpdateTaskStatusController _updateTaskStatusController =
      Get.find<UpdateTaskStatusController>();
  final DeleteTaskController _deleteTaskController =
      Get.find<DeleteTaskController>();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.taskModel.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              widget.taskModel.description,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            SizedBox(height: 10),
            Text(
              DateFormat(
                'yMMMMd',
              ).format(DateTime.parse(widget.taskModel.createdDate)),
            ),
            Row(
              children: [
                Chip(
                  label: Text(
                    widget.buttonName,
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(color: Colors.white),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  backgroundColor: _getChipColorStatus(),
                  side: BorderSide.none,
                ),
                const Spacer(),
                IconButton(onPressed: _showDialogue, icon: Icon(Icons.edit)),
                IconButton(onPressed: _deleteTask, icon: Icon(Icons.delete)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getChipColorStatus() {
    late Color color;
    switch (widget.taskStatus) {
      case TaskStatus.sNew:
        color = Colors.blue;
      case TaskStatus.progress:
        color = Colors.purple;
      case TaskStatus.completed:
        color = Colors.green;
      case TaskStatus.cancel:
        color = Colors.red;
    }
    return color;
  }

  void _showDialogue() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Update'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                onTap: () {
                  _popDialogue();
                  if (_isSelectedStatus('New')) return;
                  _changeTaskStatus('New');
                  setState(() {});
                },
                title: Text('New'),
                trailing: _isSelectedStatus('New') ? Icon(Icons.done) : null,
              ),
              ListTile(
                onTap: () {
                  _popDialogue();
                  if (_isSelectedStatus('Progress')) return;
                  _changeTaskStatus('Progress');
                  setState(() {});
                },
                title: Text('Progress'),
                trailing:
                    _isSelectedStatus('Progress') ? Icon(Icons.done) : null,
              ),
              ListTile(
                onTap: () {
                  _popDialogue();
                  if (_isSelectedStatus('Completed')) return;
                  _changeTaskStatus('Completed');
                  setState(() {});
                },
                title: Text('Completed'),
                trailing:
                    _isSelectedStatus('Completed') ? Icon(Icons.done) : null,
              ),
              ListTile(
                onTap: () {
                  _popDialogue();
                  if (_isSelectedStatus('Canceled')) return;
                  _changeTaskStatus('Canceled');
                  setState(() {});
                },
                title: Text('Canceled'),
                trailing:
                    _isSelectedStatus('Canceled') ? Icon(Icons.done) : null,
              ),
            ],
          ),
        );
      },
    );
  }

  void _popDialogue() {
    Get.back();
  }

  bool _isSelectedStatus(String status) => widget.taskModel.status == status;

  Future<void> _changeTaskStatus(String status) async {
    final bool isSuccess = await _updateTaskStatusController.updateTaskStatus(
      widget.taskModel.id,
      status,
    );

    if (isSuccess) {
      widget.refreshTask();
      widget.refreshStatus!();
      ScaffoldMessage(context, 'Status change successfully!');
    } else {
      ScaffoldMessage(context, _updateTaskStatusController.errorMessage!, true);
    }
  }

  Future<void> _deleteTask() async {
    final bool isSuccess = await _deleteTaskController.deleteTask(
      widget.taskModel.id,
    );

    if (isSuccess) {
      widget.refreshTask();
      widget.refreshStatus!();
      ScaffoldMessage(context, 'Task deleted!');
    } else {
      ScaffoldMessage(context, _deleteTaskController.errorMessage!, true);
    }
  }
}
