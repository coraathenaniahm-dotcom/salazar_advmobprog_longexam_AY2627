import 'package:flutter/material.dart';
import '../widgets/constants.dart';
import '../widgets/custom_dialogs.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_textformfield.dart';
import '../widgets/custom_inkwell_button.dart';
import '../services/user_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _firstName = TextEditingController();
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _mobile = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();
  final UserService _userService = UserService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Create account",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[

            Row(
              children: [
                Expanded(
                  child: CustomTextFormField(
                    controller: _firstName,
                    isObscure: false,
                    validator: (value) => null,
                    onSaved: (value) {},
                    fontColor: Colors.black,
                    fontSize: 16.0,
                    hintText: 'First name',
                    hintTextSize: 14.0,
                    height: 15.0,
                    width: 15.0,
                    fillColor: Colors.grey[100],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomTextFormField(
                    controller: _lastName,
                    isObscure: false,
                    validator: (value) => null,
                    onSaved: (value) {},
                    fontColor: Colors.black,
                    fontSize: 16.0,
                    hintText: 'Last name',
                    hintTextSize: 14.0,
                    height: 15.0,
                    width: 15.0,
                    fillColor: Colors.grey[100],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            CustomTextFormField(
              controller: _mobile,
              isObscure: false,
              validator: (value) => null,
              onSaved: (value) {},
              fontColor: Colors.black,
              fontSize: 16.0,
              hintText: 'Mobile number',
              hintTextSize: 14.0,
              height: 15.0,
              width: 15.0,
              fillColor: Colors.grey[100],
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 10),

            CustomTextFormField(
              controller: _email,
              isObscure: false,
              validator: (value) => null,
              onSaved: (value) {},
              fontColor: Colors.black,
              fontSize: 16.0,
              hintText: 'Email address',
              hintTextSize: 14.0,
              height: 15.0,
              width: 15.0,
              fillColor: Colors.grey[100],
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 10),

            CustomTextFormField(
              controller: _username,
              isObscure: false,
              validator: (value) => null,
              onSaved: (value) {},
              fontColor: Colors.black,
              fontSize: 16.0,
              hintText: 'Username',
              hintTextSize: 14.0,
              height: 15.0,
              width: 15.0,
              fillColor: Colors.grey[100],
            ),
            const SizedBox(height: 10),

            CustomTextFormField(
              controller: _password,
              isObscure: true,
              validator: (value) => null,
              onSaved: (value) {},
              fontColor: Colors.black,
              fontSize: 16.0,
              hintText: 'Password',
              hintTextSize: 14.0,
              height: 15.0,
              width: 15.0,
              fillColor: Colors.grey[100],
            ),
            const SizedBox(height: 5),
            const Text(
              "Password should be 8 characters, a mixture of letters and numbers consisting of at least one special character with uppercase and lowercase letters.",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 10),

            CustomTextFormField(
              controller: _confirmPassword,
              isObscure: true,
              validator: (value) => null,
              onSaved: (value) {},
              fontColor: Colors.black,
              fontSize: 16.0,
              hintText: 'Confirm Password',
              hintTextSize: 14.0,
              height: 15.0,
              width: 15.0,
              fillColor: Colors.grey[100],
            ),
            const SizedBox(height: 30),
            CustomInkwellButton(
              onTap: () async {
  
                String pattern =
                    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
                RegExp regex = RegExp(pattern);

                if (_firstName.text.isEmpty ||
                    _lastName.text.isEmpty ||
                    _mobile.text.isEmpty ||
                    _email.text.isEmpty ||
                    _username.text.isEmpty ||
                    _password.text.isEmpty ||
                    _confirmPassword.text.isEmpty) {
                  customDialog(context,
                      title: "Error",
                      content: "All fields are required to continue.");
                } else if (_mobile.text.length != 11) {
                  customDialog(context,
                      title: "Error",
                      content: "The mobile number must be 11 digits.");
                } else if (!regex.hasMatch(_password.text)) {
                  customDialog(context,
                      title: "Error",
                      content:
                          "Password should be 8 characters, a mixture of letters and numbers consisting of at least one special character with uppercase and lowercase letters.");
                } else if (_password.text != _confirmPassword.text) {
                  customDialog(context,
                      title: "Mismatch",
                      content: "Passwords do not match.");
                } else {
                  final user = await _userService.registerLocal(
                    firstName: _firstName.text.trim(),
                    lastName: _lastName.text.trim(),
                    username: _username.text.trim(),
                    email: _email.text.trim(),
                    password: _password.text,
                  );
                  if (!mounted) return;
                  Navigator.pushReplacementNamed(context, '/home', arguments: {
                    'userName': user.name,
                    'userId': user.id,
                  });
                }
              },
              height: 50.0,
              width: double.infinity,
              buttonName: 'Submit',
              fontColor: Colors.white,
              fontSize: 16.0,
              bgColor: FB_PRIMARY,
              fontWeight: FontWeight.bold,
            ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CustomFont(
                  text: "You have already an account? ",
                  fontSize: 14,
                  color: Colors.black,
                ),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/login'),
                  child: const CustomFont(
                    text: "Log in here",
                    fontSize: 14,
                    color: FB_DARK_PRIMARY,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _mobile.dispose();
    _email.dispose();
    _username.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }
}