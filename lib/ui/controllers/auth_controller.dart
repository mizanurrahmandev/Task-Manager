import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_maneger_project/data/model/user_model.dart';

class AuthController {
  static String? token;
  static UserModel? userModel;
  static const String _tokenKey = 'token';
  static const String _userDataKey = 'user-data';

  // Save user information
  static Future<void> saveUserInformation(
    String accessToken,
    UserModel user,
  ) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString(_tokenKey, accessToken);
    sharedPreferences.setString(_userDataKey, jsonEncode(user.toJson()));
    token = accessToken;
    userModel = user;

  }

  //Get user information
  static Future<void> getUserInformation() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? accessToken = sharedPreferences.getString(_tokenKey);
    String? savedUserModelString = sharedPreferences.getString(_userDataKey);
    if (savedUserModelString != null) {
      UserModel saveUserModel = UserModel.fromJson(
        jsonDecode(savedUserModelString),
      );
      userModel= saveUserModel;

    }
    token = accessToken;
  }

  static Future<void>saveUserData(UserModel user)async{
    SharedPreferences sharedPreferences =await SharedPreferences.getInstance();
    sharedPreferences.setString(_userDataKey, jsonEncode(user.toJson()));
    userModel =user;


  }

  static Future<bool>checkedIfUserLoggedIn() async{
    SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    String? userAccessToken=sharedPreferences.getString(_tokenKey);
    if(userAccessToken != null){
      await getUserInformation();
     return true;
    }
   return false;
  }
static Future<void>userDataClear()async{
    SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    await sharedPreferences.clear();
    token=null;
    userModel=null;


}


}
