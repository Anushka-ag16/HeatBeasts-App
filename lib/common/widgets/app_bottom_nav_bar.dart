import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:heatbeasts/app/routes/app_routes.dart';
import 'package:heatbeasts/config/theme/theme.dart';
import 'package:heatbeasts/core/helpers/snackbar_helper.dart';

/// Navigation controller for managing bottom navigation state across the app
class NavigationController extends GetxController {
  final RxInt currentIndex = 0.obs;

  void changePage(int index) {
    if (currentIndex.value == index) return;
    
    currentIndex.value = index;
    
    switch (index) {
      case 0:
        Get.offAllNamed(AppRoutes.home);
        break;
      case 1:
        SnackbarHelper.showInfo('Explore feature coming soon!');
        break;
      case 2:
        SnackbarHelper.showInfo('Arena feature coming soon!');
        break;
      case 3:
        Get.toNamed(AppRoutes.profile);
        break;
    }
  }

  void setIndex(int index) {
    currentIndex.value = index;
  }
}

/// Shared bottom navigation bar widget used across all screens
class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.bottomNavHeight,
      decoration: const BoxDecoration(
        color: AppColors.lightCard,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.08),
            blurRadius: 20,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, Icons.home_rounded, 'Home'),
          _buildNavItem(1, Icons.explore_outlined, 'Explore'),
          _buildNavItem(2, Icons.sports_esports_outlined, 'Arena'),
          _buildNavItem(3, Icons.person_outline, 'Profile'),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isActive = currentIndex == index;
    
    return GestureDetector(
      onTap: () => _onNavTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 70,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive ? AppColors.primary : AppColors.lightTextSecondary,
              size: AppSizes.iconLg,
            ),
            AppSpacing.vGapXs,
            Text(
              label,
              style: isActive
                  ? AppTextStyles.navBarLabelActive
                  : AppTextStyles.navBarLabel
                      .copyWith(color: AppColors.lightTextSecondary),
            ),
          ],
        ),
      ),
    );
  }

  void _onNavTap(int index) {
    if (currentIndex == index) return;
    
    switch (index) {
      case 0:
        Get.offAllNamed(AppRoutes.home);
        break;
      case 1:
        SnackbarHelper.showInfo('Explore feature coming soon!');
        break;
      case 2:
        SnackbarHelper.showInfo('Arena feature coming soon!');
        break;
      case 3:
        Get.toNamed(AppRoutes.profile);
        break;
    }
  }
}
