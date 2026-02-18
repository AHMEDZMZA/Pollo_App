import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo_app/features/bottom_nav/presentation/views/widgets/app_bottom_nav_item.dart';
import '../../../../core/widgets/animation_wrapper/animation_wrapper.dart';
import '../../../home/views/home_view.dart';
import '../manager/bottom_nav_cubit.dart';

class AppBottomNavBarView extends StatelessWidget {
  const AppBottomNavBarView({super.key});

  @override
  Widget build(BuildContext context) {
    const List<Widget> pages = [HomeView(), Scaffold(
      body: Center(
        child: Text('Page 2'),
      ),
    ), Scaffold(
      body: Center(
        child: Text('Page 3'),
      ),
    ), Scaffold(
      body: Center(
        child: Text('Page 4'),
      ),
    )];
    return BlocProvider(
      create: (context) => BottomNavCubit()..changeNavIndex(0),
      child: Scaffold(
        // endDrawer: const HomeDrawer(),
        body: BlocBuilder<BottomNavCubit, BottomNavState>(
          buildWhen: (previous, current) => current is AppNavIndexChanged,
          builder: (context, state) {
            final BottomNavCubit cubit = context.read<BottomNavCubit>();
            return IndexedStack(index: cubit.appNavIndex, children: pages);
          },
        ),
        bottomNavigationBar: const AnimationWrapper(child: AppBottomNavBar()),
      ),
    );
  }
}
