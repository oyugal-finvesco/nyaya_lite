import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';

class UploadView extends StatelessWidget {
  final TaskController taskController = Get.find(); // Use existing controller

  UploadView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Secure Upload")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Obx(
              () => taskController.selectedFile.value == null
                  ? const Text("No file selected")
                  : Text(
                      "File: ${taskController.selectedFile.value!.path.split('/').last}",
                    ),
            ),
            ElevatedButton(
              onPressed: taskController.pickImage,
              child: const Text("Select Evidence"),
            ),
            const Spacer(),
            Obx(
              () => CheckboxListTile(
                title: const Text(
                  "I confirm this document is true and correct (Legal Declaration).",
                ),
                value: taskController.declarationAccepted.value,
                onChanged: (val) =>
                    taskController.declarationAccepted.value = val!,
              ),
            ),
            const SizedBox(height: 20),
            Obx(
              () => taskController.isUploading.value
                  ? const CircularProgressIndicator()
                  : SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueGrey,
                        ),
                        // Disable button if validation fails
                        onPressed:
                            (taskController.selectedFile.value != null &&
                                taskController.declarationAccepted.value)
                            ? () => taskController.uploadEvidence()
                            : null,
                        child: const Text(
                          "Upload to Vault",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
