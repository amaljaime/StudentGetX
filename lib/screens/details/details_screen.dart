
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_getx/database/db_model.dart';
import 'package:student_getx/screens/details/controller/controller.dart';
import 'package:student_getx/screens/edit/edit_screen.dart';

class DetailsPage extends StatelessWidget {
  final StudentModel student;
  DetailsPage({super.key, required this.student});

  final DetailsController controller = Get.put(DetailsController());

  @override
  Widget build(BuildContext context) {
    controller.initialize(student);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[300],
        title: const Text('Student Details',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                fontStyle: FontStyle.italic)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: Container(
            height: 600,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              border: Border.all(),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Obx(() {
              final updated = controller.currentStudent.value;
              if (updated == null) return const CircularProgressIndicator();

              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundImage: updated.imagePath != null
                        ? FileImage(File(updated.imagePath!))
                        : null,
                    radius: 60,
                  ),
                  Text(updated.name,
                      style:
                          const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text('Age: ${updated.age}',
                      style: const TextStyle(
                          fontSize: 20,
                          color: Colors.black45,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text('Class: ${updated.Class}',
                      style: const TextStyle(
                          fontSize: 20,
                          color: Colors.black45,
                          fontWeight: FontWeight.bold)),
                  Text('Teacher: ${updated.teacher}',
                      style: const TextStyle(
                          fontSize: 20,
                          color: Colors.black45,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  OutlinedButton(
                      onPressed: () {
                        Get.to(() => EditPage(student: updated));
                      },
                      child: const Text('Edit',
                          style: TextStyle(
                              color: Colors.black87,
                              fontSize: 15,
                              fontWeight: FontWeight.bold))),
                  ElevatedButton.icon(
                    onPressed: () {
                      Get.defaultDialog(
                        title: 'Delete',
                        middleText: 'Are you sure?',
                        confirm: TextButton(
                            onPressed: controller.deleteStudentRecord,
                            child: const Text('Yes')),
                        cancel: TextButton(
                            onPressed: () => Get.back(),
                            child: const Text('No')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red[200]),
                    icon: const Icon(Icons.delete, color: Colors.black),
                    label: const Text('Delete',
                        style: TextStyle(
                            color: Colors.black87,
                            fontSize: 15,
                            fontWeight: FontWeight.bold)),
                  ),
                  OutlinedButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: const Icon(Icons.arrow_back))
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
