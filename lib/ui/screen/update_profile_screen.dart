import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_maneger_project/ui/controllers/auth_controller.dart';
import 'package:task_maneger_project/ui/controllers/profile_details_update_controller.dart';
import 'package:task_maneger_project/ui/controllers/update_profile_controller.dart';
import 'package:task_maneger_project/ui/widget/background_screen.dart';
import 'package:task_maneger_project/ui/widget/centred_circle_progress_indicater.dart';
import 'package:task_maneger_project/ui/widget/snack_bar_massege.dart';
import 'package:task_maneger_project/ui/widget/tm_app_bar.dart';

import '../../data/model/user_model.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _fNameTEController = TextEditingController();
  final TextEditingController _lNameTEController = TextEditingController();
  final TextEditingController _mobileTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final UpdateProfileController _updateProfileController =
      Get.find<UpdateProfileController>();
  final ProfileDetailsUpdateController _profileDetailsUpdateController =
      Get.find<ProfileDetailsUpdateController>();

  ImagePicker _imagePicker = ImagePicker();

  VoidCallback? onUpdateAppbar=Get.arguments;

  @override
  void initState() {
    UserModel _userModel = AuthController.userModel!;
    _emailTEController.text = _userModel.email;
    _fNameTEController.text = _userModel.firstName;
    _lNameTEController.text = _userModel.lastName;
    _mobileTEController.text = _userModel.mobile;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(fromAppBar: true),
      body: BackgroundScreen(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),
                  Text(
                    'Update Profile',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),
                  _buildImagepicker(),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _emailTEController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(hintText: 'Email'),
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Required a email';
                      }
                      return null;
                    },
                    enabled: false,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _fNameTEController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(hintText: 'First Name'),
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Required first name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _lNameTEController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(hintText: 'Last Name'),
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Required last name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _mobileTEController,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(hintText: 'Mobile'),
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Required a phone number';
                      } else if (!RegExp(
                        r'^\+?[0-9]{7,15}$',
                      ).hasMatch(value!)) {
                        return 'Enter a valid number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _passwordTEController,
                    decoration: const InputDecoration(hintText: 'Password'),
                    // validator: (String? value) {
                    //   if (value?.isNotEmpty ?? true && value!.length < 8) {
                    //     return 'Your password length must be able to 8 character';
                    //   }
                    //   ;
                    //   return null;
                    // },
                  ),
                  const SizedBox(height: 16),
                  GetBuilder<UpdateProfileController>(
                    builder: (controller) {
                      return Visibility(
                        visible: controller.profileUpdateInProgress == false,
                        replacement: const CentredCircleProgressIndicater(),
                        child: ElevatedButton(
                          onPressed: _onTapSubmitBotton,
                          child: Icon(Icons.arrow_circle_right_outlined),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSubmitBotton() {
    if (_formKey.currentState!.validate()) {
      _updateProfile();
      _passwordTEController.clear();
    }
  }

  Future<void> _updateProfile() async {
    final bool isSuccess = await _updateProfileController.updateProfile(
      _emailTEController.text.trim(),
      _fNameTEController.text.trim(),
      _lNameTEController.text.trim(),
      _mobileTEController.text.trim(),
      _passwordTEController.text,
    );
    if (isSuccess) {
      await _profileDetailUpdate();
      setState(() {});
      ScaffoldMessage(context, 'Profile Updated Successfully!');
    } else {
      ScaffoldMessage(context, _updateProfileController.errorMessage!, true);
    }
  }

  Future<void> _profileDetailUpdate() async {
    final bool isSuccess =
        await _profileDetailsUpdateController.profileDetailsUpdate();
    if (isSuccess) {
      onUpdateAppbar!();
    } else {
      ScaffoldMessage(
        context,
        _profileDetailsUpdateController.errorMessage!,
        true,
      );
    }
  }

  Widget _buildImagepicker() {
    return GestureDetector(
      onTap: _showDialogue,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              height: 50,
              width: 80,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
              ),
              alignment: Alignment.center,
              child: Text('Photo', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _updateProfileController.pickedImage?.name ??
                    'Select your Photo',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onTapPhotoPickerInCamera() async {
    XFile? image = await _imagePicker.pickImage(source: ImageSource.camera);
    if (image != null) {
      _updateProfileController.image = image;
      setState(() {});
    }
  }

  Future<void> _onTapPhotoPickerInGallery() async {
    XFile? image = await _imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _updateProfileController.image = image;
      setState(() {});
    }
  }

  void _showDialogue() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      _onTapPhotoPickerInCamera();
                      _navigatorPop();
                    },
                    icon: Icon(Icons.camera, color: Colors.green, size: 40),
                  ),
                  const Text('Camera'),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      _onTapPhotoPickerInGallery();
                      _navigatorPop();
                    },
                    icon: Icon(Icons.image, color: Colors.green, size: 40),
                  ),
                  const Text('Gallery'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _navigatorPop() {
    Get.back();
  }

  @override
  void dispose() {
    _emailTEController.dispose();
    _fNameTEController.dispose();
    _lNameTEController.dispose();
    _mobileTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }
}
