import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'category_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  _navigateToHome() async {
    // Wait for 3 seconds to show splash screen
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const CategoryScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.purple.shade700,
              Colors.blue.shade600,
              Colors.pink.shade400,
              Colors.orange.shade400,
            ],
            stops: const [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo/Icon Container
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Animated background circles
                    ...List.generate(3, (index) {
                      return Container(
                        width: 150 - (index * 20),
                        height: 150 - (index * 20),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.purple.withOpacity(0.3 - (index * 0.1)),
                            width: 2,
                          ),
                        ),
                      )
                          .animate(onPlay: (controller) => controller.repeat())
                          .scale(
                            begin: const Offset(0.8, 0.8),
                            end: const Offset(1.2, 1.2),
                            duration: Duration(milliseconds: 1500 + (index * 500)),
                            curve: Curves.easeInOut,
                          );
                    }),
                    // Main logo
                    Image.asset(
                      'assets/icon/icon.png',
                      width: 100,
                      height: 100,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback to emoji if image fails to load
                        return const Text(
                          '🎮',
                          style: TextStyle(fontSize: 80),
                        );
                      },
                    )
                        .animate()
                        .scale(
                          delay: 300.ms,
                          duration: 600.ms,
                          curve: Curves.elasticOut,
                        )
                        .then()
                        .shimmer(duration: 1000.ms, delay: 200.ms)
                        .then()
                        .shake(duration: 500.ms),
                  ],
                ),
              )
                  .animate()
                  .fadeIn(duration: 800.ms)
                  .slideY(begin: -0.5, end: 0, duration: 800.ms, curve: Curves.easeOut),

              const SizedBox(height: 40),

              // App Name
              Text(
                'GUESS',
                style: GoogleFonts.fredoka(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 4,
                  shadows: [
                    Shadow(
                      offset: const Offset(3, 3),
                      blurRadius: 10,
                      color: Colors.black.withOpacity(0.5),
                    ),
                    Shadow(
                      offset: const Offset(-3, -3),
                      blurRadius: 10,
                      color: Colors.white.withOpacity(0.2),
                    ),
                  ],
                ),
              )
                  .animate()
                  .fadeIn(delay: 400.ms, duration: 600.ms)
                  .slideX(begin: -0.3, end: 0, duration: 600.ms, delay: 400.ms)
                  .then()
                  .shimmer(duration: 1500.ms, delay: 200.ms),

              Text(
                'THE GAME',
                style: GoogleFonts.fredoka(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.yellow.shade300,
                  letterSpacing: 3,
                  shadows: [
                    Shadow(
                      offset: const Offset(3, 3),
                      blurRadius: 10,
                      color: Colors.black.withOpacity(0.5),
                    ),
                    Shadow(
                      offset: const Offset(-3, -3),
                      blurRadius: 10,
                      color: Colors.white.withOpacity(0.2),
                    ),
                  ],
                ),
              )
                  .animate()
                  .fadeIn(delay: 600.ms, duration: 600.ms)
                  .slideX(begin: 0.3, end: 0, duration: 600.ms, delay: 600.ms)
                  .then()
                  .shimmer(duration: 1500.ms, delay: 400.ms),

              const SizedBox(height: 60),

              // Tagline
              Text(
                'Challenge Your Mind',
                style: GoogleFonts.nunito(
                  fontSize: 20,
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2,
                ),
              )
                  .animate()
                  .fadeIn(delay: 1000.ms, duration: 600.ms)
                  .slideY(begin: 0.3, end: 0, duration: 600.ms, delay: 1000.ms),

              const SizedBox(height: 80),

              // Loading indicator
              SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.yellow.shade300),
                  strokeWidth: 4,
                ),
              )
                  .animate(onPlay: (controller) => controller.repeat())
                  .rotate(duration: 1500.ms)
                  .then()
                  .fadeIn(delay: 1200.ms, duration: 400.ms),
            ],
          ),
        ),
      ),
    );
  }
}

