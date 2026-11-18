import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../bloc/language/language_cubit.dart';
import 'catalog_screen.dart';
import 'favorites_screen.dart';
import 'harvest_calendar_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late final PageController _pageController;
  late final AnimationController _fabAnimationController;

  final List<Widget> _screens = const [
    CatalogScreen(),
    HarvestCalendarScreen(),
    FavoritesScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _fabAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fabAnimationController.dispose();
    super.dispose();
  }

  void _onDestinationSelected(int index) {
    if (index == _currentIndex) return;
    HapticFeedback.selectionClick();
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, lang) {
        return Scaffold(
          body: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: _screens,
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 12,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: _onDestinationSelected,
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.eco_outlined, size: 24),
                  selectedIcon: const Icon(Icons.eco, color: AppColors.primary, size: 24),
                  label: AppStrings.catalog(lang),
                ),
                NavigationDestination(
                  icon: const Icon(Icons.calendar_month_outlined, size: 24),
                  selectedIcon: const Icon(Icons.calendar_month, color: AppColors.primary, size: 24),
                  label: AppStrings.harvest(lang),
                ),
                NavigationDestination(
                  icon: const Icon(Icons.favorite_outline, size: 24),
                  selectedIcon: const Icon(Icons.favorite, color: Colors.red, size: 24),
                  label: AppStrings.favorites(lang),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
