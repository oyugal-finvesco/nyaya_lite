// lib/controllers/case_controller.dart
import 'package:get/get.dart';
import '../services/api_service.dart';
import 'auth_controller.dart';

class CaseController extends GetxController {
  var cases = [].obs;
  var isLoading = true.obs;

  final ApiService _apiService = ApiService();
  final AuthController _authController =
      Get.find(); // Find existing AuthController

  @override
  void onInit() {
    fetchCases();
    super.onInit();
  }

  void fetchCases() async {
    try {
      isLoading(true);
      var fetchedCases = await _apiService.fetchCases(
        _authController.token.value,
      );
      cases.value = fetchedCases;
    } catch (e) {
      Get.snackbar("Error", "Could not fetch cases");
    } finally {
      isLoading(false);
    }
  }
}
