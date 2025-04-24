import 'package:task_maneger_project/data/model/profile_details_model.dart';

class UpdateProfileDetailsModel{

  late final String status;
  late final  ProfileDetailsModel data;

  UpdateProfileDetailsModel.fromJson(Map<String,dynamic>jsonData){
    status=jsonData['status']?? '';
    data=ProfileDetailsModel.fromJson(jsonData['data'][0] ?? {});


  }
}