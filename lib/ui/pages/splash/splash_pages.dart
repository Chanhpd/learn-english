import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../commons/app_colors.dart';
import '../../../commons/app_themes.dart';

class SplashPages extends StatefulWidget {
  const SplashPages({super.key});

  @override
  State<SplashPages> createState() => _SplashPagesState();
}

class _SplashPagesState extends State<SplashPages>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation<double>? _fadeAnimation;
  Animation<double>? _scaleAnimation;
  Animation<Offset>? _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controller
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Fade animation
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller!,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    // Scale animation
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller!,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );

    // Slide animation
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller!,
            curve: const Interval(0.3, 0.8, curve: Curves.easeOut),
          ),
        );

    _controller?.forward();
    _navigateToMain();
  }

  Future<void> _navigateToMain() async {
    await Future.delayed(const Duration(seconds: 2));
    
    if (!mounted) return;

    // Navigate directly to main page (no authentication required)
    context.go('/main');
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),

                // Animated Chinese character with decoration
                AnimatedBuilder(
                  animation:
                      _controller ??
                      AnimationController(vsync: this, duration: Duration.zero),
                  builder: (context, child) {
                    return FadeTransition(
                      opacity: _fadeAnimation ?? AlwaysStoppedAnimation(1.0),
                      child: ScaleTransition(
                        scale: _scaleAnimation ?? AlwaysStoppedAnimation(1.0),
                        child: Container(
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.background.withValues(alpha: 0.3),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withValues(alpha: 0.4),
                                blurRadius: 30,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: const Text(
                            '学',
                            style: TextStyle(
                              fontSize: 100,
                              fontFamily: AppThemes.maShanZheng,
                              color: Color(0xffDE2910),
                              shadows: [
                                Shadow(
                                  blurRadius: 10,
                                  color: Colors.black26,
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: AppThemes.spacing32),

                // Animated text content
                SlideTransition(
                  position:
                      _slideAnimation ?? AlwaysStoppedAnimation(Offset.zero),
                  child: FadeTransition(
                    opacity: _fadeAnimation ?? AlwaysStoppedAnimation(1.0),
                    child: Column(
                      children: [
                        const Text(
                          '探索中文之美',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textOnPrimary,
                            fontFamily: AppThemes.maShanZheng,
                            letterSpacing: 2,
                            shadows: [
                              Shadow(
                                blurRadius: 8,
                                color: Colors.black26,
                                offset: Offset(1, 1),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppThemes.spacing12),
                        Text(
                          'Discover the Beauty of Chinese',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textOnPrimary.withValues(
                              alpha: 0.9,
                            ),
                            fontFamily: AppThemes.fontFamily,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const Spacer(flex: 2),

                // Loading indicator
                FadeTransition(
                  opacity: _fadeAnimation ?? AlwaysStoppedAnimation(1.0),
                  child: Column(
                    children: [
                      const CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.textOnPrimary,
                        ),
                        strokeWidth: 3,
                      ),
                      const SizedBox(height: AppThemes.spacing16),
                      Text(
                        'Loading...',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textOnPrimary.withValues(alpha: 0.7),
                          fontFamily: AppThemes.fontFamily,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
