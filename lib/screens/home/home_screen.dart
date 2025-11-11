
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:student_getx/screens/home/controller/home_screen_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[300],
        title: const Text(
          'Students info',
          style: TextStyle(
              color: Colors.black87,
              fontStyle: FontStyle.italic,
              fontSize: 20,
              fontWeight: FontWeight.w700),
        ),
        actions: [
          TextButton.icon(
            onPressed: controller.logout,
            label: const Text("Logout"),
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Align(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Container(
            width: 800,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              border: Border.all(color: Colors.black),
              gradient: LinearGradient(
                colors: [Colors.blue.shade200, Colors.white, Colors.blue.shade100],
                begin: Alignment.topRight,
                end: Alignment.bottomRight,
              ),
            ),
            padding: const EdgeInsets.all(10.0),
            child: SingleChildScrollView(
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    const Text(
                      'Students Portal',
                      style: TextStyle(
                          color: Colors.black87,
                          fontSize: 30,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: controller.pickImage,
                      child: Obx(() => CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.grey[300],
                            backgroundImage: controller.image.value != null
                                ? FileImage(File(controller.image.value!.path))
                                : null,
                            child: controller.image.value == null
                                ? const Icon(Icons.person, size: 50, color: Colors.white70)
                                : null,
                          )),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: controller.nameField,
                      decoration: const InputDecoration(
                          label: Text('Name'), hintText: 'Enter Name', border: OutlineInputBorder()),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Name Required';
                        if (!RegExp(r'^[A-Za-z\s]+$').hasMatch(value)) {
                          return 'Only letters and spaces allowed';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: controller.ageField,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                          label: Text('Age'), hintText: 'Enter Age', border: OutlineInputBorder()),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Age Required';
                        if (num.tryParse(value) == null) return 'Enter a valid number';
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: controller.classField,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                          label: Text('Class'), hintText: 'Enter Class', border: OutlineInputBorder()),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Class Required';
                        if (num.tryParse(value) == null) return 'Enter a valid number';
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: controller.teacherField,
                      decoration: const InputDecoration(
                          label: Text("Teacher's Name"),
                          hintText: "Enter Teacher's Name",
                          border: OutlineInputBorder()),
                      validator: (value) {
                        if (value == null || value.isEmpty) return "Teacher's Name Required";
                        if (!RegExp(r'^[A-Za-z\s]+$').hasMatch(value)) {
                          return 'Only letters and spaces allowed';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      onPressed: controller.addStudentAndClearForm,
                      icon: const Icon(Icons.add, color: Colors.white),
                      label: const Text('Add', style: TextStyle(color: Colors.white)),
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
}
