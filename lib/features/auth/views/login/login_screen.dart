import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:territory_capture_app/features/auth/controllers/login/login_controller.dart';
import 'package:territory_capture_app/shared/widgets/map_background_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  late AnimationController _mapAnimController;

  @override
  void initState() {
    super.initState();
    _mapAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _mapAnimController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginController>();
    return Scaffold(
      body: Stack(
        children: [
          AnimatedBuilder(
            animation: _mapAnimController,
            builder: (context, child) {
              // Subtle scale and translate effect
              final scale = 1.2 + (_mapAnimController.value * 0.1);
              final translate = -20.0 * _mapAnimController.value;

              return Transform.translate(
                offset: Offset(translate, translate),
                child: Transform.scale(
                  scale: scale,
                  child: const MapBackground(),
                ),
              );
            },
          ),
          TweenAnimationBuilder(
            tween: Tween<double>(begin: 1.0, end: 0.0),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOutCubic,
            builder: (context, double val, child) {
              return Transform.translate(
                offset: Offset(0, val * 300), // Slide up effect
                child: Opacity(opacity: 1.0 - val, child: child),
              );
            },
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.6),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 30,
                            spreadRadius: 5,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Welcome Back",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "Claim your territory today.",
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                          const SizedBox(height: 32),

                          // Google Button
                          _buildButton(
                            text: "Continue with Google",
                            icon: const Icon(
                              Icons.g_mobiledata,
                              color: Colors.black,
                              size:
                                  50, // Using standard flutter icon as placeholder
                            ),

                            // Using standard flutter icon as placeholder
                            color: Colors.white,
                            textColor: Colors.black87,
                            border: Colors.grey.shade300,
                            onTap: () {
                              controller.loginInWithGoogle();
                            },
                          ),
                          const SizedBox(height: 16),

                          const SizedBox(height: 24),
                          Text(
                            "By continuing, you agree to the Terms of Service.",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade400,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required String text,
    Widget? icon,
    required Color color,
    required Color textColor,
    Color? border,
    bool isPrimary = false,
    required VoidCallback onTap,
  }) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(12),
      elevation: isPrimary ? 8 : 0,
      shadowColor: isPrimary
          ? const Color(0xFF4285F4).withOpacity(0.4)
          : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          height: 54,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: border != null ? Border.all(color: border) : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[icon, const SizedBox(width: 8)],
              Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
