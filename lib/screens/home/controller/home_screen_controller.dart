
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:student_getx/database/db_functions.dart';
import 'package:student_getx/database/db_model.dart';
import 'package:student_getx/main.dart';

class HomeController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final nameField = TextEditingController();
  final ageField = TextEditingController();
  final classField = TextEditingController();
  final teacherField = TextEditingController();

  final picker = ImagePicker();
  Rx<XFile?> image = Rx<XFile?>(null);

  final DbController db = Get.find<DbController>();

  Future<void> pickImage() async {
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      image.value = pickedImage;
    } else {
      Get.snackbar(
        "Required",
        "Photo Required",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> addStudentAndClearForm() async {
    if (!formKey.currentState!.validate()) return;

    final student = StudentModel(
      name: nameField.text.trim(),
      age: ageField.text.trim(),
      Class: classField.text.trim(),
      teacher: teacherField.text.trim(),
      imagePath: image.value?.path,
    );

    await db.addStudent(student); 

    nameField.clear();
    ageField.clear();
    classField.clear();
    teacherField.clear();
    image.value = null;

    Get.back(); // Return to previous screen
  }

  Future<void> logout() async {
    final confirm = await Get.dialog<bool>(
      AlertDialog(
        title: const Text("Sign Out!"),
        content: const Text("Are you sure?"),
        actions: [
          TextButton(onPressed: () => Get.back(result: false), child: const Text("No")),
          TextButton(onPressed: () => Get.back(result: true), child: const Text("Yes")),
        ],
      ),
    );
    if (confirm == true) {
      final pref = await SharedPreferences.getInstance();
      await pref.setBool(saveKey, false);
      Get.offAllNamed('/login');
    }
  }
}
