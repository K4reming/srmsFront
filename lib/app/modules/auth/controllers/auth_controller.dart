import 'package:get/get.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var isPasswordHidden = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    try {
      // اعمل هنا التحقق (مثلاً عن طريق API)
      // إذا نجح: انتقل للصفحة الرئيسية أو اعرض رسالة
      await Future.delayed(const Duration(seconds: 2));
      Get.offAllNamed('/home'); // أو اسم الصفحة الرئيسية
    } catch (e) {
      Get.snackbar('Login Failed', 'Invalid email or password');
    } finally {
      isLoading.value = false;
    }
  }
}
