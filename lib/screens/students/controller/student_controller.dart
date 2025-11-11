
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:student_getx/database/db_functions.dart';
import 'package:student_getx/database/db_model.dart';

class StudentController extends GetxController {
  final DbController db = Get.find<DbController>();

  final searchController = TextEditingController();

  var students = <StudentModel>[].obs;
  var displayedStudents = <StudentModel>[].obs;
  var isGridView = false.obs;

  @override
  void onInit() {
    super.onInit();

  
    students.value = db.studentListNotifier;
    displayedStudents.value = db.studentListNotifier;

    ever(db.studentListNotifier, (List<StudentModel> updatedList) {
      students.value = updatedList;
      displayedStudents.value = updatedList;
    });
  }

  void toggleView() {
    isGridView.value = !isGridView.value;
  }

  void filterStudents() {
    final query = searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      displayedStudents.value = students;
    } else {
      displayedStudents.value = students
          .where((student) => student.name.toLowerCase().contains(query))
          .toList();
    }
  }
}
