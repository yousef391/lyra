/// Model representing a single onboarding page.
class OnboardingPageModel {
  const OnboardingPageModel({
    required this.assetPath,
    required this.title,
    required this.description,
  });

  final String assetPath;
  final String title;
  final String description;
}
