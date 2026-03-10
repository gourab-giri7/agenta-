import 'package:get/state_manager.dart';

class Getxcontroller extends GetxController {
  // main screen
  RxBool isLogined = false.obs;
  RxString email = ''.obs;
  // // Home screen
  // RxList taskList = [].obs;
  // Login Screen
  RxBool isHide = true.obs;
  RxBool isLoddingLogin = false.obs;
  // Sign Up Screen
  RxBool passwordIsHide = true.obs;
  RxBool confirmpasswordIsHide = true.obs;
  RxBool isLoddingSignUp = false.obs;
  // Add task screen
  RxString date = 'Select date'.obs;
  RxString time = 'Select Time'.obs;
  // task details screen
  RxBool iscompleted = false.obs;
  // edit task screen
  RxString editDate = 'Select date'.obs;
  RxString editTime = 'Select Time'.obs;
}
