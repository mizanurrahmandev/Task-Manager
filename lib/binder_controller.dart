import 'package:get/get.dart';
import 'package:task_maneger_project/ui/controllers/add_new_task_controller.dart';
import 'package:task_maneger_project/ui/controllers/count_task_controller.dart';
import 'package:task_maneger_project/ui/controllers/delete_task_controller.dart';
import 'package:task_maneger_project/ui/controllers/email_verify_controller.dart';
import 'package:task_maneger_project/ui/controllers/login_controller.dart';
import 'package:task_maneger_project/ui/controllers/profile_details_update_controller.dart';
import 'package:task_maneger_project/ui/controllers/status_by _all_task_controller.dart';
import 'package:task_maneger_project/ui/controllers/pin_verify_controller.dart';
import 'package:task_maneger_project/ui/controllers/register_controller.dart';
import 'package:task_maneger_project/ui/controllers/reset_password_controller.dart';
import 'package:task_maneger_project/ui/controllers/update_profile_controller.dart';
import 'package:task_maneger_project/ui/controllers/update_task_status_controller.dart';

class BinderController extends Bindings{
  @override
  void dependencies() {
    Get.put( LoginController());
    Get.put(RegisterController());
    Get.put(EmailVerifyController());
    Get.put(PinVerifyController());
    Get.put(ResetPasswordController());
    Get.put(StatusByAllTaskController());
    Get.put(CountTaskController());
    Get.put(AddNewTaskController());
    Get.put(UpdateProfileController());
    Get.put(ProfileDetailsUpdateController());
    Get.put(UpdateTaskStatusController());
    Get.put(DeleteTaskController());

  }



}
