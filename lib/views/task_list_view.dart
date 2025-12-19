import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';
import 'upload_view.dart';

class TaskListView extends StatelessWidget {
  final TaskController taskController = Get.put(TaskController());

  TaskListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(taskController.currentCaseTitle.value)),
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.upload_file),
        label: const Text("Evidence"),
        onPressed: () => Get.to(() => UploadView()),
      ),
      body: Obx(() {
        if (taskController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: taskController.tasks.length,
          itemBuilder: (context, index) {
            final task = taskController.tasks[index];
            return Card(
              child: ListTile(
                title: Text(task['description'] ?? "No Description"),
                subtitle: Text("Status: ${task['status']}"),
                trailing: Icon(
                  Icons.circle,
                  color: task['priority'] == 'HIGH' ? Colors.red : Colors.green,
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
