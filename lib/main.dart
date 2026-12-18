import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/splash_onboarding.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const ShivOnlineApp());
}

class ShivOnlineApp extends StatelessWidget {
  const ShivOnlineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShivOnlineService — Pure Veg Food Delivery',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const SplashScreen(),
      // Keep layouts stable on phones with large system font settings:
      // respect accessibility scaling but clamp extremes so cards/rows
      // never break on any device.
      builder: (context, child) {
        final media = MediaQuery.of(context);
        return MediaQuery(
          data: media.copyWith(
            textScaler: media.textScaler.clamp(
              minScaleFactor: 0.9,
              maxScaleFactor: 1.25,
            ),
          ),
          // Ensure all screens respect system status bar (time, battery, signal)
          // so content never overlaps the top system icons.
          child: SafeArea(top: true, child: child ?? const SizedBox.shrink()),
        );
      },
    );
  }
}
