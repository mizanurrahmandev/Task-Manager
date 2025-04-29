import 'package:get/get.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';

class EmailVerifyController extends GetxController{
  bool _emailVerifyInProgress=false;
  bool get emailVerifyInProgress=>_emailVerifyInProgress;
  String? _errorMessage;
  String? get errorMessage=>_errorMessage;

  
  Future<bool>emailVerify(String email)async{
    bool isSuccess=false;
    _emailVerifyInProgress=true;
    update();
    NetworkResponse response=await NetworkClient.getRequest(url: ApiUrl.recoverVerifyEmail(email));
    if(response.isSuccess){
      isSuccess=true;
      _errorMessage=null;

    }else{

      _errorMessage=response.errorMessage;
    }
    _emailVerifyInProgress=false;
    update();
    return isSuccess;
  }
  
  
}