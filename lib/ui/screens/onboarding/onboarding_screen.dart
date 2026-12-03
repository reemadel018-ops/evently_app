import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_styles.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/ui/common/widgets/custom_elevated_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class OnboardingItem {
  final String lightImage;
  final String darkImage;
  final String title;
  final String description;

  const OnboardingItem({
    required this.lightImage,
    required this.darkImage,
    required this.title,
    required this.description,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();
  int currentPage = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  List<OnboardingItem> _buildItems(AppLocalizations localizations) {
    return [
      OnboardingItem(
        lightImage: AppAssets.onboardingEventsLightImage,
        darkImage: AppAssets.onboardingEventsDarkImage,
        title: localizations.onboarding_title_1,
        description: localizations.onboarding_description_1,
      ),
      OnboardingItem(
        lightImage: AppAssets.onboardingPlanningLightImage,
        darkImage: AppAssets.onboardingPlanningDarkImage,
        title: localizations.onboarding_title_2,
        description: localizations.onboarding_description_2,
      ),
      OnboardingItem(
        lightImage: AppAssets.onboardingConnectLightImage,
        darkImage: AppAssets.onboardingConnectDarkImage,
        title: localizations.onboarding_title_3,
        description: localizations.onboarding_description_3,
      ),
    ];
  }

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, AppRoutes.loginRouteName);
  }

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var localizations = AppLocalizations.of(context)!;
    var textTheme = Theme.of(context).textTheme;
    bool isDark = themeProvider.isDarkMode();
    var items = _buildItems(localizations);
    bool isLastPage = currentPage == items.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: height * 0.02,
            children: [
              // Top bar: back - logo - skip
              Row(
                children: [
                  SizedBox(
                    width: 72,
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Visibility(
                        visible: currentPage > 0,
                        child: IconButton(
                          onPressed: () {
                            pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          icon: Icon(
                            Icons.arrow_back_ios_new,
                            size: 20,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Image.asset(
                        isDark ? AppAssets.eventlyDark : AppAssets.eventlyLight,
                        height: height * 0.04,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 72,
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Visibility(
                        visible: !isLastPage,
                        child: TextButton(
                          onPressed: _goToLogin,
                          child: Text(
                            localizations.skip,
                            style: textTheme.labelMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: pageController,
                  itemCount: items.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) =>
                      _buildPage(items[index], isDark, items.length),
                ),
              ),
              CustomElevatedButton(
                onPressed: () {
                  if (isLastPage) {
                    _goToLogin();
                  } else {
                    pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                verticalPadding: height * 0.01,
                child: Text(
                  isLastPage ? localizations.get_started : localizations.next,
                  style: AppStyles.semi20White,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingItem item, bool isDark, int pagesCount) {
    var height = context.height;
    var textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 5,
          child: Image.asset(
            isDark ? item.darkImage : item.lightImage,
            fit: BoxFit.contain,
          ),
        ),
        SizedBox(height: height * 0.02),
        _buildIndicator(pagesCount),
        SizedBox(height: height * 0.02),
        Expanded(
          flex: 4,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: height * 0.015,
              children: [
                Text(item.title, style: textTheme.headlineLarge),
                Text(item.description, style: textTheme.bodyLarge?.copyWith(fontSize: 16)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIndicator(int pagesCount) {
    final primaryColor = Theme.of(context).primaryColor;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 6,
      children: List.generate(pagesCount, (index) {
        bool isSelected = index == currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: isSelected ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isSelected
                ? primaryColor
                : primaryColor.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8),
          ),
        );
      }),
    );
  }
}