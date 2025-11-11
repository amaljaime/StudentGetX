
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:student_getx/database/db_functions.dart';
import 'package:student_getx/database/db_model.dart';

class DetailsController extends GetxController {
  late StudentModel student;
  final currentStudent = Rxn<StudentModel>();

  void initialize(StudentModel stu) {
    student = stu;
    currentStudent.value = stu;
  }

  Future<void> deleteStudentRecord() async {
    await Get.find<DbController>().deleteStudent(student);
    Get.back(); // close dialog
    Get.back(); // go back
  }
}
