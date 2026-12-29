import 'package:flutter/material.dart';
import 'package:task_manager_app_with_api/task_manager/controller/auth_controller.dart';
import 'package:task_manager_app_with_api/task_manager/screens/login_screen.dart';
import 'package:task_manager_app_with_api/task_manager/screens/main_nav_screen.dart';
import 'package:task_manager_app_with_api/task_manager/utils/asset_path.dart';
import 'package:task_manager_app_with_api/task_manager/widget/screen_bg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    moveToNextScreen();
  }

  Future<void> moveToNextScreen() async {
    await Future.delayed(const Duration(seconds: 3));

    await AuthController.getUserData();
    final bool isLogin = await AuthController.isUserLogin();

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => isLogin ? const MainNavScreen() : const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenBG(
      child: Center(
        child: Image.asset(AssetPath.logo, width: 300, height: 300),
      ),
    );
  }
}

