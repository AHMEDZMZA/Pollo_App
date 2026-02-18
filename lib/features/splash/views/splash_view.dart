import 'package:flutter/material.dart';
import 'package:pollo_app/core/sources/images_app.dart';
import '../../onboarding/views/onboarding_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> imageAnimation;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    imageAnimation = Tween<Offset>(
      begin: const Offset(0, -10),
      end: const Offset(0, 0),
    ).animate(animationController);
    animationController.forward();
    Future.delayed(const Duration(seconds: 6), () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) {
            return const OnboardingView();
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SlideTransition(
          position: imageAnimation,
          child: Image.asset(ImagesApp.logoImage, fit: BoxFit.cover,width: 228.91,height: 95.74227142333984,),
        ),
      ),
    );
  }
}
