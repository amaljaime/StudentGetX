

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:image_picker/image_picker.dart';
import 'package:student_getx/database/db_functions.dart';
import 'package:student_getx/database/db_model.dart';

class EditController extends GetxController {
  late StudentModel student;

  final nameCtrl = ''.obs;
  final ageCtrl = ''.obs;
  final classCtrl = ''.obs;
  final teacherCtrl = ''.obs;
  final imagePath = RxnString();

  final formKey = GlobalKey<FormState>();

  // Optional: For loading state handling
  final isSaving = false.obs;


  void initialize(StudentModel stu) {
    student = stu;
    nameCtrl.value = stu.name;
    ageCtrl.value = stu.age;
    classCtrl.value = stu.Class;
    teacherCtrl.value = stu.teacher;
    imagePath.value = stu.imagePath;
  }


  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      imagePath.value = picked.path;
    }
  }


  Future<void> saveStudent() async {
    if (formKey.currentState?.validate() != true) return;

    isSaving.value = true;

    final updatedStudent = StudentModel(
      id: student.id,
      name: nameCtrl.value,
      age: ageCtrl.value,
      Class: classCtrl.value,
      teacher: teacherCtrl.value,
      imagePath: imagePath.value,
    );

   await Get.find<DbController>().updateDetails(updatedStudent);

    isSaving.value = false;

    Get.back(); // Go back after save
    Get.snackbar("Success", "Student updated successfully",
        snackPosition: SnackPosition.BOTTOM);
  }
}
