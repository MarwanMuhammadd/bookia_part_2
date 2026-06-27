import 'package:bookia_store/core/constant/app_images.dart';
import 'package:bookia_store/core/styles/colors.dart';
import 'package:bookia_store/core/widgets/custom_svg_picture.dart';
import 'package:bookia_store/feature/cart/presentation/cubit/cart_cubit.dart';
import 'package:bookia_store/feature/cart/presentation/page/cart_page.dart';
import 'package:bookia_store/feature/home/presentation/cubit/home_cubit.dart';
import 'package:bookia_store/feature/home/presentation/page/home_page.dart';
import 'package:bookia_store/feature/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:bookia_store/feature/wishlist/presentation/page/wishlist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainAppScreen extends StatefulWidget {
  const MainAppScreen({super.key});

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int selectedIndex = 0;
  List<Widget> screens = [
    BlocProvider(
      create: (context) => HomeCubit()..getHomeData(),
      child: HomePage(),
    ),
    BlocProvider(
      create: (context) => WishlistCubit()..getWishList(),
      child: WishListScreen(),
    ),
    BlocProvider(create: (context) => CartCubit()..getCart(), child: CartPage()),
    Container(color: Colors.yellow),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: [
          BottomNavigationBarItem(
            icon: CustomSvgPicture(path: AppImages.homeSvg),
            label: 'Home',
            activeIcon: CustomSvgPicture(
              path: AppImages.homeSvg,
              color: AppColors.primaryColor,
            ),
          ),
          BottomNavigationBarItem(
            icon: CustomSvgPicture(path: AppImages.bookmarkSvg),
            label: 'WishList',
            activeIcon: CustomSvgPicture(
              path: AppImages.bookmarkSvg,
              color: AppColors.primaryColor,
            ),
          ),
          BottomNavigationBarItem(
            icon: CustomSvgPicture(path: AppImages.cartSvg),
            label: 'Cart',
            activeIcon: CustomSvgPicture(
              path: AppImages.cartSvg,
              color: AppColors.primaryColor,
            ),
          ),
          BottomNavigationBarItem(
            icon: CustomSvgPicture(path: AppImages.profileSvg),
            label: 'Profile',
            activeIcon: CustomSvgPicture(
              path: AppImages.profileSvg,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
