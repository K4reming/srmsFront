import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:srms/app/core/injection/injection_container.dart';
import 'package:srms/app/presentation/theme/app_theme.dart';
import 'package:srms/app/presentation/routes/app_routes.dart';
import 'package:srms/app/presentation/pages/splash/splash_page.dart';
import 'package:srms/app/presentation/pages/auth/login_page.dart';
import 'package:srms/app/presentation/pages/dashboard/dashboard_page.dart';
import 'package:srms/app/presentation/pages/menu/menu_page.dart';
import 'package:srms/app/presentation/controllers/menu_controller.dart'
    as app_menu_controller;
import 'package:srms/app/presentation/controllers/cart_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize dependencies
  await initializeDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'SRMS - School Resource Management System',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      getPages: [
        GetPage(
          name: AppRoutes.splash,
          page: () => const SplashPage(),
        ),
        GetPage(
          name: AppRoutes.login,
          page: () => const LoginPage(),
        ),
        GetPage(
          name: AppRoutes.dashboard,
          page: () => const DashboardPage(),
        ),
        GetPage(
          name: AppRoutes.menu,
          page: () => const MenuPage(),
          binding: BindingsBuilder<void>(() {
            Get.lazyPut<app_menu_controller.MenuController>(
              () => app_menu_controller.MenuController(),
            );
            Get.lazyPut<CartController>(
              () => CartController(
                getCart: di(),
                addToCart: di(),
                updateCartItemQuantity: di(),
                removeFromCart: di(),
                clearCart: di(),
              ),
            );
          }),
        ),
        // Add more routes here as needed
      ],
      // For now, fallback to menu page for missing routes
      unknownRoute: GetPage(
        name: '/unknown',
        page: () => const MenuPage(),
      ),
    );
  }
}
