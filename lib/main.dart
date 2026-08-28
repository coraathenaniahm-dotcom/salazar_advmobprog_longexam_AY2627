import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/loading_screen.dart';
import 'screens/settings_screen.dart';
import 'providers/theme_provider.dart';
import 'widgets/constants.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static final ThemeProvider themeProvider = ThemeProvider.instance;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeProvider,
      builder: (context, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Facebook Replication',
        themeMode: themeProvider.themeMode,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: FB_PRIMARY,
            brightness: Brightness.light,
          ),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: const ColorScheme.dark(
            primary: FB_PRIMARY,
            secondary: FB_LIGHT_PRIMARY,
            surface: Color(0xFF30283D),
            surfaceContainerHighest: Color(0xFF3B324B),
            onSurface: Color(0xFFF7F0FA),
            onSurfaceVariant: Color(0xFFD6C9DE),
          ),
          scaffoldBackgroundColor: Color(0xFF241E2E),
          cardColor: Color(0xFF30283D),
          dividerColor: Color(0xFF655A70),
        ),
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => const SplashScreen(),
          '/loading': (context) => const LoadingScreen(),
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/home': (context) => HomeScreen(themeProvider: themeProvider),
          '/settings': (context) => SettingsScreen(
                userName: _userName(context),
                themeProvider: themeProvider,
              ),
        },
      ),
    );
  }

  static String _userName(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments is Map<String, dynamic> && arguments['userName'] is String) {
      return arguments['userName'] as String;
    }
    return 'Your account';
  }
}
