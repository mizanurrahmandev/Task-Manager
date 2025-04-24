import 'dart:core';

class ApiUrl{

  static final String _baseUrl='http://35.73.30.144:2005/api/v1';
  static String registration='$_baseUrl/registration';
  static String login='$_baseUrl/login';
  static String profileUpdate='$_baseUrl/profileUpdate';
  static String profileDetails='$_baseUrl/ProfileDetails';
  static String createTask='$_baseUrl/createTask';
  static String recoverVerifyEmail(String email)=>'$_baseUrl/RecoverVerifyEmail/${email}';
  static String recoverVerifyOtp(String email, String otp)=>'$_baseUrl//RecoverVerifyOtp/${email}/${otp}';
  static String recoverResetPassword='$_baseUrl/RecoverResetPassword';
  static String taskStatusCount='$_baseUrl/taskStatusCount';
  static String listTaskByStatus(String status)=>'$_baseUrl/listTaskByStatus/${status}';
  static String updateTaskStatus(String id ,String status)=>'$_baseUrl//updateTaskStatus/${id}/${status}';
  static String deleteTask(String id)=>'$_baseUrl/deleteTask/${id}';


}