import 'package:flutter/material.dart';
import '../widgets/constants.dart';
import '../widgets/custom_dialogs.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_textformfield.dart';
import '../widgets/custom_inkwell_button.dart';
import './home_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/user_service.dart';
import '../providers/theme_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final UserService _userService = UserService();

  Future<void> login() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      customDialog(context,
          title: 'Error', content: 'Please enter both email and password');
      return;
    }

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            content: SizedBox(
              width: 100,
              height: 100,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(FB_PRIMARY),
                  ),
                  SizedBox(height: 20),
                  Text('Logging in...'),
                ],
              ),
            ),
          );
        },
      );

    try {
      final user = await _userService.login(
        _emailController.text.trim(),
        _passwordController.text,
      );
      if (!mounted) return;
      Navigator.pop(context);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (build) => HomeScreen(
              themeProvider: ThemeProvider.instance,
            ),
            settings: RouteSettings(
              arguments: {
                'userName': user.name,
                'userId': user.id,
              },
            ),
          ),
        );
    } catch (error) {
      if (!mounted) return;
      Navigator.pop(context);
      customDialog(context,
          title: 'Login failed', content: 'Invalid username or password');
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Spacer(),
              CachedNetworkImage(
                imageUrl:
                    'https://images.seeklogo.com/logo-png/30/1/barbie-logo-png_seeklogo-305492.png',
                height: 100,
                width: 100,
                fit: BoxFit.contain,
                placeholder: (context, url) => const SizedBox(
                  height: 100,
                  width: 100,
                ),
                errorWidget: (context, url, error) =>
                    const Icon(Icons.error, size: 50),
              ),
              const SizedBox(height: 20),
              const Text(
                "fbkoto.com",
                style: TextStyle(
                  color: FB_PRIMARY,
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 40),
              CustomTextFormField(
                controller: _emailController,
                isObscure: false,
                validator: (value) => value!.isEmpty ? 'Enter username' : null,
                onSaved: (value) {},
                fontColor: Colors.black,
                fontSize: 16.0,
                hintText: 'Username or email',
                hintTextSize: 14.0,
                height: 18.0,
                width: 15.0,
                fillColor: Colors.grey[100],
              ),
              const SizedBox(height: 12),
              CustomTextFormField(
                controller: _passwordController,
                isObscure: true,
                validator: (value) => value!.isEmpty ? 'Enter password' : null,
                onSaved: (value) {},
                fontColor: Colors.black,
                fontSize: 16.0,
                hintText: 'Password',
                hintTextSize: 14.0,
                height: 18.0,
                width: 15.0,
                fillColor: Colors.grey[100],
              ),
              const SizedBox(height: 20),
              CustomInkwellButton(
                onTap: () {
                  login();
                },
                height: 50.0,
                width: double.infinity,
                buttonName: 'Log In',
                fontColor: Colors.white,
                fontSize: 18.0,
                bgColor: FB_PRIMARY,
                fontWeight: FontWeight.bold,
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CustomFont(
                    text: "You do not have account? ",
                    fontSize: 14,
                    color: Colors.black,
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/register'),
                    child: const CustomFont(
                      text: "Register here",
                      fontSize: 14,
                      color: FB_DARK_PRIMARY,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
