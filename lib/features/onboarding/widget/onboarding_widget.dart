import 'package:pollo_app/core/sources/images_app.dart';

class OnboardingWidget {
  final String image;
  final String title;
  final String subtitle;

  OnboardingWidget({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

List<OnboardingWidget> data = [
  OnboardingWidget(
    image: ImagesApp.onboardingImage1,
    title: "Welcome To",
    subtitle:
        "Pollo Store! The perfect place to\n purchase veterinary products easily and safely",
  ),
  OnboardingWidget(
    image: ImagesApp.onboardingImage2,
    title: "All-in-One Veterinary Solution!",
    subtitle:
        "Manage poultry, livestock, fish, and pets effortlessly with a complete farm management solution at your fingertips",
  ),
  OnboardingWidget(
    image: ImagesApp.onboardingImage3,
    title: "Expert Advice & Veterinary Support!",
    subtitle:
        "Connect with expert veterinarians for quick guidance to care for your animals and resolve health issues efficiently",
  ),
];
