
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:student_getx/screens/details/details_screen.dart';
import 'package:student_getx/screens/home/home_screen.dart';
import 'package:student_getx/screens/students/controller/student_controller.dart';

class Liststudents extends StatelessWidget {
  Liststudents({super.key});

  final StudentController controller = Get.put(StudentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      bottomNavigationBar: SizedBox(
        width: MediaQuery.of(context).size.width * 100,
        child: ElevatedButton.icon(
          onPressed: () {
            Get.to(() => HomePage());
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
          ),
          icon: const Icon(Icons.add, color: Colors.white, size: 25),
          label: const Text(
            'Add',
            style: TextStyle(
                color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.blue[300],
        title: const Text(
          'Students',
          style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              fontStyle: FontStyle.italic),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 45,
                      child: TextField(
                        controller: controller.searchController,
                        decoration: const InputDecoration(
                          labelText: 'Search',
                          labelStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black38,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(40)),
                            gapPadding: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: controller.filterStudents,
                    child: const Text(
                      'Search',
                      style: TextStyle(
                          color: Colors.black87,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Obx(() => IconButton(
                    onPressed: controller.toggleView,
                    icon: Icon(controller.isGridView.value
                        ? Icons.list
                        : Icons.grid_on),
                  )),
            ),
            Expanded(
              child: Obx(() {
                final students = controller.displayedStudents;
                if (controller.isGridView.value) {
                  return GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: students.length,
                    itemBuilder: (context, index) {
                      final data = students[index];
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              backgroundImage: data.imagePath != null
                                  ? FileImage(File(data.imagePath!))
                                  : null,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              data.name,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            OutlinedButton(
                              onPressed: () {
                                Get.to(() => DetailsPage(student: data));
                              },
                              child: const Icon(Icons.list),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                } else {
                  return ListView.separated(
                    itemCount: students.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) {
                      final data = students[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: data.imagePath != null
                              ? FileImage(File(data.imagePath!))
                              : null,
                          radius: 30,
                        ),
                        title: Text(
                          data.name,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                        trailing: OutlinedButton(
                          onPressed: () {
                            Get.to(() => DetailsPage(student: data));
                          },
                          child: const Icon(Icons.list),
                        ),
                      );
                    },
                  );
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
}
