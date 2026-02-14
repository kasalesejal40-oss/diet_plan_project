import 'package:flutter/material.dart';
import 'Authentication/login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE0F2F1), // Light mint
              Color(0xFFB2DFDB), // Soft teal
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 🌿 App Icon Container (Card feel)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 12,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.local_dining,
                  size: 64,
                  color: Color(0xFF00695C),
                ),
              ),

              const SizedBox(height: 24),

              // App Name
              const Text(
                "Diet Planner",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00695C),
                ),
              ),

              const SizedBox(height: 8),

              // Tagline
              const Text(
                "Eat Healthy • Live Better",
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF004D40),
                ),
              ),

              const SizedBox(height: 40),

              // Loader
              const CircularProgressIndicator(
                strokeWidth: 3,
                color: Color(0xFF00695C),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
