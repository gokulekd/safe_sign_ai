import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:safe_sign_ai/core/theme/app_colors.dart';
import 'package:safe_sign_ai/presentation/screens/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      'title': 'Legal Clarity\nin Seconds',
      'description':
          'Scan any contract and instantly uncover\nhidden risks, fees, and traps before you\nsign.',
      'icon': Icons.verified_user_rounded,
      'iconColor': const Color(0xFFFF8C00), // AppColors.accent
      'innerCircle': const Color(0xFF3B271E), // Dark Brown/Orange
      'outerCircle': const Color(0xFF1D2436), // Deep Muted Blue
    },
    {
      'title': 'Snap & Analyze',
      'description':
          'Take a photo of any contract or upload from\nyour gallery. Our AI reads every clause for\nyou.',
      'icon': Icons.crop_free_rounded,
      'iconColor': const Color(0xFF00E599), // Neon Green
      'innerCircle': const Color(0xFF0F3A3A), // Dark Teal
      'outerCircle': const Color(0xFF162A3C), // Deep Muted Teal
    },
    {
      'title': 'Negotiate\nwith Confidence',
      'description':
          'Get word-for-word negotiation scripts to\npush back on unfair terms and protect your\ninterests.',
      'icon': CupertinoIcons.chat_bubble_2_fill,
      'iconColor': const Color(0xFF5A67D8), // Purple/Blue
      'innerCircle': const Color(0xFF202652), // Dark Purple
      'outerCircle': const Color(0xFF192440), // Deep Muted Indigo
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.of(context).pushReplacement(
        CupertinoPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFF0A1324,
      ), // Matches the dark navy background
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: CupertinoButton(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    CupertinoPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    color: Color(0xFF9098A3), // Light Muted Grey
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            color: _pages[index]['outerCircle'] as Color,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Container(
                              width: 140,
                              height: 140,
                              decoration: BoxDecoration(
                                color: _pages[index]['innerCircle'] as Color,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Icon(
                                  _pages[index]['icon'] as IconData,
                                  size: 60,
                                  color: _pages[index]['iconColor'] as Color,
                                ),
                              ),
                            ),
                          ),
                        ).animate().scale(
                          duration: 400.ms,
                          curve: Curves.easeOutBack,
                        ),
                        const SizedBox(height: 50),
                        Text(
                              _pages[index]['title'] as String,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: -0.5,
                                height: 1.2,
                              ),
                            )
                            .animate()
                            .fadeIn(delay: 200.ms)
                            .slideY(begin: 0.1, end: 0),
                        const SizedBox(height: 24),
                        Text(
                              _pages[index]['description'] as String,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Color(0xFFA2A8B4),
                                height: 1.5,
                                fontWeight: FontWeight.w400,
                              ),
                            )
                            .animate()
                            .fadeIn(delay: 400.ms)
                            .slideY(begin: 0.1, end: 0),
                      ],
                    ),
                  );
                },
              ),
            ),
            // Page Indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  height: 6,
                  width: _currentPage == index ? 24 : 6,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? AppColors.accent
                        : const Color(0xFF384252),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            // Bottom Action Button
            Padding(
              padding: const EdgeInsets.only(
                left: 24.0,
                right: 24.0,
                bottom: 24.0,
              ),
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: _nextPage,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _currentPage == _pages.length - 1
                            ? 'Get Started'
                            : 'Next',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
