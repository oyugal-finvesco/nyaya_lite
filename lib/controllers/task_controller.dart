import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../services/api_service.dart';
import 'auth_controller.dart';

class TaskController extends GetxController {
  var tasks = [].obs;
  var isLoading = true.obs;
  var isUploading = false.obs;
  var currentCaseId = "".obs; // Track which case we are viewing
  var currentCaseTitle = "".obs;

  // Upload State
  var selectedFile = Rxn<File>();
  var declarationAccepted = false.obs;

  final ApiService _apiService = ApiService();
  final AuthController _authController = Get.find();

  @override
  void onInit() {
    // READ ARGUMENTS PASSED FROM CASE LIST
    if (Get.arguments != null) {
      currentCaseId.value = Get.arguments['case_id'];
      currentCaseTitle.value = Get.arguments['case_title'];
      fetchTasks(currentCaseId.value);
    }
    super.onInit();
  }

  void fetchTasks(String caseId) async {
    try {
      isLoading(true);
      var fetchedTasks = await _apiService.fetchTasks(
        caseId,
        _authController.token.value,
      );
      tasks.value = fetchedTasks;
    } catch (e) {
      Get.snackbar("Error", "Could not fetch tasks");
    } finally {
      isLoading(false);
    }
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedFile.value = File(image.path);
    }
  }

  // Update uploadEvidence to use dynamic ID
  Future<void> uploadEvidence() async {
    if (selectedFile.value == null || !declarationAccepted.value) return;

    try {
      isUploading(true);
      await _apiService.uploadFile(
        currentCaseId.value, // Use the stored ID
        selectedFile.value!,
        _authController.token.value,
      );
      Get.back();
      Get.snackbar("Success", "Evidence Uploaded Securely");

      // Reset state
      selectedFile.value = null;
      declarationAccepted.value = false;
    } catch (e) {
      Get.snackbar("Error", "Upload Failed");
    } finally {
      isUploading(false);
    }
  }
}
