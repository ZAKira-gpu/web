import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:website_portfolio/home_page.dart';
import 'package:website_portfolio/widgets/navbar.dart';
import 'package:website_portfolio/widgets/hero_section.dart';
import 'package:website_portfolio/theme/gradient_theme.dart'; // import the theme

void main() {
  // Web-specific optimizations
  if (kIsWeb) {
    // Optimize for mobile browsers
    WidgetsFlutterBinding.ensureInitialized();
  }

  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zaki\'s Portfolio',
      debugShowCheckedModeBanner: false,
      // Performance optimizations for web
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            // Optimize text scaling for mobile
            textScaleFactor:
                kIsWeb ? 1.0 : MediaQuery.of(context).textScaleFactor,
            // Reduce animation duration on mobile for better performance
            platformBrightness: MediaQuery.of(context).platformBrightness,
          ),
          child: child!,
        );
      },
      theme: ThemeData(
        fontFamily: 'Roboto',
        // Optimize for web performance
        useMaterial3: false, // Disable Material 3 for better performance
        // Reduce animation duration globally
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
            TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
            TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
          },
        ),
        extensions: <ThemeExtension<dynamic>>[
          GradientTheme(
            background: const LinearGradient(
              colors: [Color(0xFFfafcfb), Color(0xFF45a99d)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ],
      ),
      home: const HomePage(),
    );
  }
}
