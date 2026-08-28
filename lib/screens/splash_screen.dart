import 'dart:async';
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/user_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    getIsLogin();
  }

  Future<void> getIsLogin() async {
    // Keep the splash screen visible while the app starts.
    await Future<void>.delayed(const Duration(seconds: 5));

    User? user;
    try {
      // Read the saved user from the device.
      user = await UserService().restoreSavedUser();
    } catch (_) {
      // Open login if the saved data cannot be read.
      user = null;
    }

    if (!mounted) return;
    // Go to Home when logged in, or Login when logged out.
    Navigator.pushReplacementNamed(
      context,
      user == null ? '/login' : '/home',
      arguments: user == null
          ? null
          : {
              'userName': user.name,
              'userId': user.id,
            },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: const Color(0xFFFAF7FF),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/barbie.png',
              height: 110,
              width: 110,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.image_not_supported,
                size: 56,
                color: Color(0xFF1D3557),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'NUBD Exchange',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 22),
            const SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFFC107)),
                strokeWidth: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
