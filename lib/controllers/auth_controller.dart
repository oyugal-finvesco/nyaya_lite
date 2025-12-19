import 'package:get/get.dart';
import '../services/api_service.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var token = ''.obs;
  final ApiService _apiService = ApiService();

  Future<void> login(String email, String password) async {
    try {
      isLoading(true);
      final data = await _apiService.login(email, password);
      token.value = data['token'];
      Get.toNamed('/cases'); // Navigate to Dashboard
    } catch (e) {
      print(e);
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }

  void logout() {
    token.value = '';
    Get.offAllNamed('/login');
  }
}
