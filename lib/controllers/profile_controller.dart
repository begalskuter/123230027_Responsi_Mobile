import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../services/favorite_service.dart';

class ProfileController extends GetxController {
  final authService = AuthService();
  final favoriteService = FavoriteService();

  final email = '-'.obs;
  final favoriteCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  Future<void> loadProfile() async {
    email.value = await authService.getEmail();
    favoriteCount.value = favoriteService.getFavorites().length;
  }

  Future<void> logout() async {
    await authService.logout();
    Get.offAllNamed('/login');
  }
}
