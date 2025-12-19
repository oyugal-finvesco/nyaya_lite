// lib/views/case_list_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/case_controller.dart';
import '../controllers/auth_controller.dart';
import 'task_list_view.dart';

class CaseListView extends StatelessWidget {
  // Initialize Controller
  final CaseController caseController = Get.put(CaseController());

  CaseListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cases"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Get.find<AuthController>().logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (caseController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (caseController.cases.isEmpty) {
          return const Center(child: Text("No cases assigned."));
        }

        return ListView.builder(
          itemCount: caseController.cases.length,
          itemBuilder: (context, index) {
            final caseItem = caseController.cases[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ListTile(
                leading: CircleAvatar(child: Text("${index + 1}")),
                // Note: Using keys that match your SQL Database
                title: Text(
                  caseItem['case_title'] ?? "Case #${caseItem['case_id']}",
                ),
                subtitle: Text("Status: ${caseItem['status']}"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  // Navigate to Tasks, passing arguments
                  Get.toNamed(
                    '/tasks',
                    arguments: {
                      'case_id': caseItem['case_id'].toString(),
                      'case_title': caseItem['case_title'],
                    },
                  );
                },
              ),
            );
          },
        );
      }),
    );
  }
}
