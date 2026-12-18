import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'location_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2600), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, anim, _) =>
              FadeTransition(opacity: anim, child: const OnboardingScreen()),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(gradient: AppGradients.primary),
          child: Stack(
            children: [
              // decorative glossy blobs
              Positioned(
                top: -70,
                right: -50,
                child: _blob(210, Colors.white.withValues(alpha: 0.16)),
              ),
              Positioned(
                bottom: -90,
                left: -60,
                child: _blob(250, Colors.white.withValues(alpha: 0.12)),
              ),
              Positioned(
                top: 130,
                left: -30,
                child: _blob(
                  110,
                  const Color(0xFFFFC98A).withValues(alpha: 0.35),
                ),
              ),
              SafeArea(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0.7, end: 1),
                        duration: const Duration(milliseconds: 900),
                        curve: Curves.easeOutBack,
                        builder: (_, v, child) =>
                            Transform.scale(scale: v, child: child),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.22),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          ),
                          child: const OmLogo(size: 92),
                        ),
                      ),
                      const SizedBox(height: 26),
                      Text(
                        'ShivOnlineService',
                        style: AppText.display(color: Colors.white),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'EXPRESS PURE VEG FOOD',
                        style: AppText.body(
                          color: Colors.white70,
                          size: 13,
                        ).copyWith(letterSpacing: 3),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.45),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            VegMark(size: 15, filledBg: true),
                            SizedBox(width: 8),
                            Text(
                              '100% Pure Veg & Satvik • Gandhinagar',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 44),
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: const Duration(milliseconds: 2000),
                        curve: Curves.easeInOut,
                        builder: (_, v, _) => Container(
                          width: 150,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: FractionallySizedBox(
                              widthFactor: v,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(99),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _blob(double s, Color c) => Container(
    width: s,
    height: s,
    decoration: BoxDecoration(
      color: c,
      shape: BoxShape.circle,
      boxShadow: [BoxShadow(color: c, blurRadius: 40, spreadRadius: 10)],
    ),
  );
}

class _OnboardPage {
  final String image, title, desc;
  const _OnboardPage(this.image, this.title, this.desc);
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _page = PageController();
  int _index = 0;

  static const _pages = [
    _OnboardPage(
      Img.banner,
      '100% Shuddh Shakahari\n& Satvik Food',
      'Every kitchen is FSSAI-registered and verified pure veg. No onion-garlic Satvik & Jain options too.',
    ),
    _OnboardPage(
      Img.kathiyawadi,
      'Ghar Jaisa Gujarati\n& Kathiyawadi Swad',
      'Fresh thalis, bajri rotla, lasaniya sabji and live farsan — made hot, delivered hot.',
    ),
    _OnboardPage(
      Img.sweets,
      'Desi Gir Cow Ghee\nMithai & Farsan',
      'Mysore pak, khaman, khandvi and chilled chaas-lassi, delivered across Gandhinagar in minutes.',
    ),
  ];

  void _next() {
    if (_index == _pages.length - 1) {
      _goLocation();
    } else {
      _page.nextPage(
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goLocation() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LocationScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _goLocation,
                  child: Text(
                    'Skip',
                    style: AppText.body(
                      size: 15,
                    ).copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _page,
                  itemCount: _pages.length,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemBuilder: (_, i) {
                    final p = _pages[i];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          const SizedBox(height: 8),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(34),
                              boxShadow: AppShadows.card,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(34),
                              child: Stack(
                                children: [
                                  Image.asset(
                                    p.image,
                                    height: 330,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                  Positioned(
                                    top: 14,
                                    right: 14,
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: AppShadows.soft,
                                      ),
                                      child: const VegMark(size: 20),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                          Text(
                            p.title,
                            textAlign: TextAlign.center,
                            style: AppText.h1(),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            p.desc,
                            textAlign: TextAlign.center,
                            style: AppText.muted(size: 15),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_pages.length, (i) {
                  final active = i == _index;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 260),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 26 : 9,
                    height: 9,
                    decoration: BoxDecoration(
                      gradient: active ? AppGradients.primary : null,
                      color: active ? null : AppColors.border,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  );
                }),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 22, 24, 28),
                child: GlossyButton(
                  text: _index == _pages.length - 1 ? 'Get Started' : 'Next',
                  icon: Icons.arrow_forward_rounded,
                  onTap: _next,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
