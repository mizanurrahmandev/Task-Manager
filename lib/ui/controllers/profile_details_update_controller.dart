import 'package:task_maneger_project/data/model/update_profile_details_model.dart';
import 'package:task_maneger_project/data/model/user_model.dart';
import 'package:task_maneger_project/data/service/network_client.dart';
import 'package:task_maneger_project/data/service/utils/api_url.dart';
import 'package:task_maneger_project/ui/controllers/auth_controller.dart';

class ProfileDetailsUpdateController{
  String? _errorMessage;
  String? get errorMessage=>_errorMessage;

  Future<bool>profileDetailsUpdate()async{
    bool isSuccess=false;
    NetworkResponse response =await NetworkClient.getRequest(url: ApiUrl.profileDetails);
    if(response.isSuccess){
      UpdateProfileDetailsModel updateProfileDetailsModel=UpdateProfileDetailsModel.fromJson(response.data!);
      Map<String,dynamic>profileData={
        "_id": updateProfileDetailsModel.data.id,
        "email": updateProfileDetailsModel.data.email,
        "firstName": updateProfileDetailsModel.data.firstName,
        "lastName": updateProfileDetailsModel.data.lastName,
        "mobile": updateProfileDetailsModel.data.mobile,
        "password": updateProfileDetailsModel.data.password,
        "createdDate": updateProfileDetailsModel.data.createdDate,
        "photo": updateProfileDetailsModel.data.photo,

      };
      UserModel userModel=UserModel.fromJson(profileData);
      await AuthController.saveUserInformation(AuthController.token!, userModel);
      await AuthController.getUserInformation();
      isSuccess=true;
      _errorMessage=null;

    }else{
      _errorMessage=response.errorMessage;
    }
    return isSuccess;
  }

}