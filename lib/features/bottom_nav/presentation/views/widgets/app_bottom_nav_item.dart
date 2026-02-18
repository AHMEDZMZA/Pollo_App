import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/sources/app_colors.dart';
import '../../../../../core/sources/styles.dart';
import '../../manager/bottom_nav_cubit.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final BottomNavCubit cubit = context.watch<BottomNavCubit>();
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: cubit.appNavIndex,
      onTap: cubit.changeNavIndex,
      backgroundColor: AppColors.background,
      selectedLabelStyle: TextStyles.style12Regular(),
      unselectedLabelStyle: TextStyles.style12Regular(),
      elevation: 8,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_outline),
          activeIcon: Icon(Icons.favorite),
          label: 'Favorites',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.add_box_outlined),
          activeIcon: Icon(Icons.add_box),
          label: 'Add',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
