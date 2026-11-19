import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/localization/app_strings.dart';
import '../bloc/language/language_cubit.dart';
import 'catalog_screen.dart';
import 'favorites_screen.dart';
import 'harvest_calendar_screen.dart';

// Codex (OpenAI) helped redesign the bottom navigation bar.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  late final PageController _pageController;

  final List<Widget> _screens = const [
    CatalogScreen(),
    HarvestCalendarScreen(),
    FavoritesScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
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
          bottomNavigationBar: SafeArea(
            top: false,
            minimum: const EdgeInsets.fromLTRB(14, 4, 14, 7),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                removeBottom: true,
                child: NavigationBar(
                  selectedIndex: _currentIndex,
                  onDestinationSelected: _onDestinationSelected,
                  destinations: [
                    NavigationDestination(
                      icon: const Icon(Icons.grid_view_outlined, size: 24),
                      selectedIcon: const Icon(
                        Icons.grid_view_rounded,
                        size: 24,
                      ),
                      label: AppStrings.catalog(lang),
                    ),
                    NavigationDestination(
                      icon: const Icon(Icons.calendar_month_outlined, size: 24),
                      selectedIcon: const Icon(Icons.calendar_month, size: 24),
                      label: AppStrings.harvest(lang),
                    ),
                    NavigationDestination(
                      icon: const Icon(Icons.favorite_outline, size: 24),
                      selectedIcon: const Icon(Icons.favorite, size: 24),
                      label: AppStrings.favorites(lang),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
