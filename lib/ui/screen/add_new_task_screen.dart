import 'package:flutter/material.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';
import 'package:task_maneger_project/ui/widget/background_screen.dart';
import 'package:task_maneger_project/ui/widget/centred_circle_progress_indicater.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';
import 'package:task_maneger_project/ui/widget/tm_app_bar.dart';

class AddNewTaskScreen extends StatefulWidget {
  const AddNewTaskScreen({super.key});

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
  final TextEditingController _titleTEController = TextEditingController();
  final TextEditingController _descriptionTEController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _fromAddTaskInProgress = false;


  VoidCallback? updateTaskAndCount;
  @override
  void didChangeDependencies() {

    super.didChangeDependencies();
    final args=ModalRoute.settingsOf(context)?.arguments;
    updateTaskAndCount=args as VoidCallback?;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(),
      body: BackgroundScreen(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),
                  Text(
                    'Add New Task',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _titleTEController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(hintText: 'Title'),
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Required title';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _descriptionTEController,
                    maxLines: 6,
                    decoration: const InputDecoration(
                      hintText: 'Description',
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                    ),
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Required description';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Visibility(
                    visible: _fromAddTaskInProgress == false,
                    replacement: const CentredCircleProgressIndicater(),
                    child: ElevatedButton(
                      onPressed: _onTapSubmitButton,
                      child: Icon(Icons.arrow_circle_right_outlined),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSubmitButton() {
    if (_formKey.currentState!.validate()) {
      _submitTask();
    }
  }

  Future<void> _submitTask() async {
    _fromAddTaskInProgress = true;
    setState(() {});
    Map<String, dynamic> requestBody = {
      "title": _titleTEController.text.trim(),
      "description": _descriptionTEController.text.trim(),
      "status": "New",
    };
    NetworkResponse response = await NetworkClient.postRequest(
      url: ApiUrl.createTask,
      body: requestBody,
    );
    _fromAddTaskInProgress = false;
    setState(() {});
    if(response.isSuccess){
      // Navigator.pushNamedAndRemoveUntil(context, '/mainButtom',(route) => false,);
      updateTaskAndCount!();
      ScaffoldMessage(context, 'Task added successfully!');
      _clearController();

    }else{

      ScaffoldMessage(context, response.errorMessage,true);
    }

  }
  void _clearController(){
    _titleTEController.clear();
    _descriptionTEController.clear();

  }
  @override
  void dispose() {
    _titleTEController.dispose();
    _descriptionTEController.dispose();
    super.dispose();
  }

}
