
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:student_getx/database/db_model.dart';
import 'package:student_getx/screens/edit/controller/controller.dart';

class EditPage extends StatelessWidget {
  final StudentModel student;
  EditPage({super.key, required this.student});

  final EditController controller = Get.put(EditController());

  @override
  Widget build(BuildContext context) {
    controller.initialize(student); // initialize with passed student

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[300],
        title: const Text('Edit Details'),
      ),
      body: Align(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Container(
            height: 600,
            width: 350,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.blue[100],
              border: Border.all(),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(10),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: controller.pickImage,
                      child: Obx(() => CircleAvatar(
                            radius: 40,
                            backgroundImage: controller.imagePath.value != null
                                ? FileImage(File(controller.imagePath.value!))
                                : null,
                          )),
                    ),
                    const SizedBox(height: 20),
                    Obx(() => _buildTextFormField(
                          label: "Name",
                          initialValue: controller.nameCtrl.value,
                          onChanged: (val) => controller.nameCtrl.value = val,
                          validator: (val) {
                            final regex = RegExp(r'^[A-Za-z\s]+$');
                            if (val == null || val.isEmpty) {
                              return 'Name required';
                            } else if (!regex.hasMatch(val)) {
                              return 'Only letters & spaces allowed';
                            }
                            return null;
                          },
                        )),
                    const SizedBox(height: 10),
                    Obx(() => _buildTextFormField(
                          label: "Age",
                          initialValue: controller.ageCtrl.value,
                          keyboardType: TextInputType.number,
                          onChanged: (val) => controller.ageCtrl.value = val,
                          validator: (val) {
                            if (val == null || val.isEmpty) return 'Required';
                            if (num.tryParse(val) == null) {
                              return 'Enter a valid number';
                            }
                            return null;
                          },
                        )),
                    const SizedBox(height: 10),
                    Obx(() => _buildTextFormField(
                          label: "Class",
                          initialValue: controller.classCtrl.value,
                          keyboardType: TextInputType.number,
                          onChanged: (val) => controller.classCtrl.value = val,
                          validator: (val) {
                            if (val == null || val.isEmpty) return 'Required';
                            if (num.tryParse(val) == null) {
                              return 'Enter a valid number';
                            }
                            return null;
                          },
                        )),
                    const SizedBox(height: 10),
                    Obx(() => _buildTextFormField(
                          label: "Teacher's Name",
                          initialValue: controller.teacherCtrl.value,
                          onChanged: (val) => controller.teacherCtrl.value = val,
                          validator: (val) {
                            final regex = RegExp(r'^[A-Za-z\s]+$');
                            if (val == null || val.isEmpty) {
                              return 'Required';
                            } else if (!regex.hasMatch(val)) {
                              return 'Only letters & spaces allowed';
                            }
                            return null;
                          },
                        )),
                    const SizedBox(height: 30),
                    ElevatedButton.icon(
                      onPressed: controller.saveStudent,
                      icon: const Icon(Icons.done, color: Colors.white),
                      label: const Text('Save',
                          style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required String label,
    required String initialValue,
    required Function(String) onChanged,
    TextInputType? keyboardType,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      initialValue: initialValue,
      decoration: InputDecoration(
        label: Text(label),
        border: const OutlineInputBorder(),
      ),
      keyboardType: keyboardType,
      validator: validator,
      onChanged: onChanged,
    );
  }
}
