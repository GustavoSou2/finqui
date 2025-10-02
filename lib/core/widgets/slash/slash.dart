import 'package:finqui/core/theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late final AnimationController _skeletonController;
  late final AnimationController _dotsController;
  late final Animation<double> _skeletonAnimation;

  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );

    // Controla o efeito skeleton (brilho no texto)
    _skeletonController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    // Adiciona curva não linear
    _skeletonAnimation = CurvedAnimation(
      parent: _skeletonController,
      curve: Curves.easeInOutCubic,
    );

    // Controla os dots (bolas flutuantes)
    _dotsController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    // Timer para redirecionar depois de X segundos
    Future.delayed(const Duration(seconds: 1), () {
      bool isLoggedIn = true; // aqui você faz a verificação real
      if (isLoggedIn) {
        context.go('/home');
      } else {
        context.go('/login');
      }
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _skeletonController.dispose();
    _dotsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Bolinhas flutuantes
          AnimatedBuilder(
            animation: _dotsController,
            builder: (context, child) {
              return Stack(
                children: [
                  _buildDot(
                    screenWidth * -0.1,
                    screenHeight * -0.14,
                    _dotsController.value,
                  ),
                  _buildDot(
                    screenWidth * 0.8,
                    screenHeight * 0.86,
                    _dotsController.value,
                  ),
                ],
              );
            },
          ),

          // Texto com efeito skeleton (não linear)
          Center(
            child: AnimatedBuilder(
              animation: _skeletonAnimation,
              builder: (context, child) {
                return ShaderMask(
                  shaderCallback: (bounds) {
                    return LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Colors.white.withOpacity(0.1),
                        Colors.white,
                        Colors.white.withOpacity(0.1),
                      ],
                      stops: [
                        (_skeletonAnimation.value - 0.3).clamp(0.0, 1.0),
                        _skeletonAnimation.value,
                        (_skeletonAnimation.value + 0.3).clamp(0.0, 1.0),
                      ],
                    ).createShader(bounds);
                  },
                  child: Text(
                    "Finqui",
                    style: GoogleFonts.montserrat(
                      fontSize: screenWidth * 0.1,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(double left, double top, double animationValue) {
    return Positioned(
      left: left,
      top: top + (animationValue * 20 - 10), // sobe e desce
      child: Container(
        width: 200,
        height: 200,
        decoration: const BoxDecoration(
          color: Color.fromARGB(42, 31, 61, 136),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
