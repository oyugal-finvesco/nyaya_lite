import 'package:get/get.dart';
import '../services/api_service.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var token = ''.obs;
  var isPasswordVisible = false.obs;

  final ApiService _apiService = ApiService();

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading(true);
      final data = await _apiService.login(email, password);
      token.value = data['token'];
      Get.offAllNamed('/cases');
    } catch (e) {
      print(e);
      Get.snackbar(
        "Login Failed",
        e.toString().replaceAll('Exception: ', ''), // Cleaner error message
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.errorContainer,
        colorText: Get.theme.colorScheme.onErrorContainer,
      );
    } finally {
      isLoading(false);
    }
  }

  void logout() {
    token.value = '';
    // reset visibility on logout so it's hidden next time
    isPasswordVisible.value = false;
    Get.offAllNamed('/login');
  }
}
